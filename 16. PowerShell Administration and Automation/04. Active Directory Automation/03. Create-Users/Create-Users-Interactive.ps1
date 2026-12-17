#requires -Version 5.1
<#
.SYNOPSIS
    Interactive bulk Active Directory user provisioning from a CSV file.

.DESCRIPTION
    Opens a file picker for Users.csv, validates the CSV and domain password
    minimum length, previews users without exposing passwords, asks for an
    explicit CREATE confirmation, creates missing department OUs, and creates
    only accounts that do not already exist. Existing accounts are skipped;
    their passwords and attributes are never changed.

.EXPECTED CSV COLUMNS
    FullName,GivenName,Surname,SamAccountName,Department,Title,InitialPassword
#>

$ErrorActionPreference = 'Stop'
$ExpectedDomain = 'netlab.com'
$AllowedDepartments = @('HR', 'IT', 'Compliance', 'Finance', 'Marketing', 'Sales')

function Stop-WithMessage {
    param([Parameter(Mandatory)][string]$Message)
    Write-Host "`nERROR: $Message" -ForegroundColor Red
    Read-Host 'Press Enter to close' | Out-Null
    exit 1
}

try {
    # Require an interactive Windows desktop for the CSV picker.
    Add-Type -AssemblyName System.Windows.Forms
    Add-Type -AssemblyName System.Drawing

    Write-Host '=============================================' -ForegroundColor Cyan
    Write-Host ' NETLAB - INTERACTIVE AD USER PROVISIONING' -ForegroundColor Cyan
    Write-Host '=============================================' -ForegroundColor Cyan
    Write-Host 'Select your Users.csv file in the file window.' -ForegroundColor Yellow

    $Picker = New-Object System.Windows.Forms.OpenFileDialog
    $Picker.Title = 'Select the Active Directory Users CSV file'
    $Picker.Filter = 'CSV files (*.csv)|*.csv|All files (*.*)|*.*'
    $Picker.Multiselect = $false
    $Picker.CheckFileExists = $true
    $Picker.FileName = 'Users.csv'
    if ($PSScriptRoot -and (Test-Path -LiteralPath $PSScriptRoot)) {
        $Picker.InitialDirectory = $PSScriptRoot
    }

    $DialogResult = $Picker.ShowDialog()
    if ($DialogResult -ne [System.Windows.Forms.DialogResult]::OK) {
        Write-Host 'No CSV selected. Nothing was changed.' -ForegroundColor Yellow
        exit 0
    }
    $CsvPath = $Picker.FileName
    $Picker.Dispose()

    Write-Host "`nSelected CSV: $CsvPath" -ForegroundColor Green

    # Load Active Directory tools and verify the target domain.
    Import-Module ActiveDirectory -ErrorAction Stop
    $Domain = Get-ADDomain -ErrorAction Stop
    if ($Domain.DNSRoot -ne $ExpectedDomain) {
        Stop-WithMessage "Connected domain is '$($Domain.DNSRoot)', but this script is intended for '$ExpectedDomain'."
    }
    $BaseDN = $Domain.DistinguishedName

    # Import and validate the CSV schema.
    $Users = @(Import-Csv -LiteralPath $CsvPath -ErrorAction Stop)
    if ($Users.Count -eq 0) {
        Stop-WithMessage 'The selected CSV contains no user records.'
    }

    $RequiredColumns = @('FullName','GivenName','Surname','SamAccountName','Department','Title','InitialPassword')
    $ActualColumns = @($Users[0].PSObject.Properties.Name)
    $MissingColumns = @($RequiredColumns | Where-Object { $_ -notin $ActualColumns })
    if ($MissingColumns.Count -gt 0) {
        Stop-WithMessage "CSV is missing columns: $($MissingColumns -join ', ')."
    }

    # Validate records without ever printing password values.
    $SeenSam = @{}
    $RowNumber = 1
    foreach ($User in $Users) {
        $RowNumber++
        foreach ($Field in @('FullName','GivenName','SamAccountName','Department','Title','InitialPassword')) {
            if ([string]::IsNullOrWhiteSpace([string]$User.$Field)) {
                Stop-WithMessage "CSV row $RowNumber has an empty required field: $Field."
            }
        }
        if ($User.Department -notin $AllowedDepartments) {
            Stop-WithMessage "CSV row $RowNumber has unsupported department '$($User.Department)'. Allowed values: $($AllowedDepartments -join ', ')."
        }
        if ($User.SamAccountName.Length -gt 20 -or $User.SamAccountName -notmatch '^[A-Za-z0-9._-]+$') {
            Stop-WithMessage "CSV row $RowNumber has an invalid SamAccountName '$($User.SamAccountName)'. Use 1-20 letters, digits, dots, underscores or hyphens."
        }
        $SamKey = $User.SamAccountName.ToLowerInvariant()
        if ($SeenSam.ContainsKey($SamKey)) {
            Stop-WithMessage "Duplicate SamAccountName in CSV: '$($User.SamAccountName)'."
        }
        $SeenSam[$SamKey] = $true
        if ($User.InitialPassword.Length -lt 1) {
            Stop-WithMessage "CSV row $RowNumber has an empty initial password."
        }
    }

    # Check minimum password length before making any AD changes.
    $PasswordPolicy = Get-ADDefaultDomainPasswordPolicy -ErrorAction Stop
    $TooShort = @($Users | Where-Object { $_.InitialPassword.Length -lt $PasswordPolicy.MinPasswordLength })
    if ($TooShort.Count -gt 0) {
        $ProblemNames = ($TooShort | ForEach-Object { "$($_.SamAccountName) ($($_.InitialPassword.Length) chars)" }) -join ', '
        Stop-WithMessage "The domain minimum password length is $($PasswordPolicy.MinPasswordLength), but these CSV passwords are shorter: $ProblemNames. No OUs or users have been created. Use passwords that comply with the existing policy; do not weaken the domain policy just for this script."
    }

    # Identify which accounts will be created and which will be skipped.
    $Preflight = foreach ($User in $Users) {
        $ExistingBySam = Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'" -ErrorAction Stop
        $Upn = "$($User.SamAccountName)@$ExpectedDomain"
        $ExistingByUpn = Get-ADUser -Filter "UserPrincipalName -eq '$Upn'" -ErrorAction Stop
        $Conflict = $null
        if ($ExistingBySam) {
            $Conflict = 'Already exists (will be skipped)'
        }
        elseif ($ExistingByUpn) {
            $Conflict = 'UPN already used by another account (will be skipped)'
        }
        [PSCustomObject]@{
            FullName = $User.FullName
            Username = $User.SamAccountName
            Department = $User.Department
            Title = $User.Title
            PlannedAction = if ($Conflict) { $Conflict } else { 'Create new account' }
        }
    }

    # Show preview but never show InitialPassword.
    Write-Host "`nDomain: $ExpectedDomain" -ForegroundColor Cyan
    Write-Host "CSV records: $($Users.Count)" -ForegroundColor Cyan
    Write-Host "Domain minimum password length: $($PasswordPolicy.MinPasswordLength)" -ForegroundColor Cyan
    Write-Host "Password complexity enabled: $($PasswordPolicy.ComplexityEnabled)" -ForegroundColor Cyan
    Write-Host "`nAccount preview (passwords are hidden):" -ForegroundColor Yellow
    $Preflight | Format-Table FullName, Username, Department, Title, PlannedAction -AutoSize

    $ToCreate = @($Preflight | Where-Object PlannedAction -eq 'Create new account').Count
    $ToSkip = $Users.Count - $ToCreate
    Write-Host "New accounts to create: $ToCreate" -ForegroundColor Green
    Write-Host "Existing/conflicting accounts to skip: $ToSkip" -ForegroundColor Yellow

    if ($ToCreate -eq 0) {
        Write-Host 'No new accounts need to be created. Nothing was changed.' -ForegroundColor Yellow
        Read-Host 'Press Enter to close' | Out-Null
        exit 0
    }

    Write-Host "`nThis operation will create missing department OUs and new user accounts." -ForegroundColor Yellow
    Write-Host 'Existing accounts will NOT be modified and their passwords will NOT be reset.' -ForegroundColor Yellow
    $Confirmation = Read-Host 'Type CREATE to continue'
    if ($Confirmation -cne 'CREATE') {
        Write-Host 'Cancelled. No OUs or users were created.' -ForegroundColor Yellow
        exit 0
    }

    # Create or locate department OUs.
    $OUPaths = @{}
    foreach ($Department in ($Users.Department | Sort-Object -Unique)) {
        $ExistingOU = Get-ADOrganizationalUnit `
            -Filter "Name -eq '$Department'" `
            -SearchBase $BaseDN `
            -SearchScope OneLevel `
            -ErrorAction Stop

        if ($ExistingOU) {
            $OUPaths[$Department] = $ExistingOU[0].DistinguishedName
            Write-Host "OU exists: $Department" -ForegroundColor DarkYellow
        }
        else {
            $NewOU = New-ADOrganizationalUnit `
                -Name $Department `
                -Path $BaseDN `
                -ProtectedFromAccidentalDeletion $true `
                -PassThru `
                -ErrorAction Stop
            $OUPaths[$Department] = $NewOU.DistinguishedName
            Write-Host "Created OU: $Department" -ForegroundColor Green
        }
    }

    # Create new users. Plain-text passwords are never displayed or written to logs.
    $Results = New-Object System.Collections.Generic.List[object]
    foreach ($User in $Users) {
        $Sam = $User.SamAccountName
        $Upn = "$Sam@$ExpectedDomain"

        # Recheck immediately before creating, to reduce duplicate-account risk.
        $ExistingBySam = Get-ADUser -Filter "SamAccountName -eq '$Sam'" -ErrorAction Stop
        $ExistingByUpn = Get-ADUser -Filter "UserPrincipalName -eq '$Upn'" -ErrorAction Stop
        if ($ExistingBySam -or $ExistingByUpn) {
            [void]$Results.Add([PSCustomObject]@{ Username=$Sam; Department=$User.Department; Status='Skipped'; Details='Account or UPN already exists' })
            Write-Host "Skipped existing/conflicting account: $Sam" -ForegroundColor Yellow
            continue
        }

        try {
            $SecurePassword = ConvertTo-SecureString -String $User.InitialPassword -AsPlainText -Force
            $Parameters = @{
                Name = $User.FullName
                DisplayName = $User.FullName
                GivenName = $User.GivenName
                SamAccountName = $Sam
                UserPrincipalName = $Upn
                Department = $User.Department
                Title = $User.Title
                Description = "$($User.Department) department - $($User.Title)"
                Path = $OUPaths[$User.Department]
                AccountPassword = $SecurePassword
                Enabled = $true
                ChangePasswordAtLogon = $false
                PasswordNeverExpires = $false
                ErrorAction = 'Stop'
            }
            if (-not [string]::IsNullOrWhiteSpace([string]$User.Surname)) {
                $Parameters.Surname = $User.Surname
            }

            New-ADUser @Parameters
            [void]$Results.Add([PSCustomObject]@{ Username=$Sam; Department=$User.Department; Status='Created'; Details='Account created successfully' })
            Write-Host "Created: $Sam" -ForegroundColor Green
        }
        catch {
            [void]$Results.Add([PSCustomObject]@{ Username=$Sam; Department=$User.Department; Status='Failed'; Details=$_.Exception.Message })
            Write-Host "Failed: $Sam - $($_.Exception.Message)" -ForegroundColor Red
        }
        finally {
            $SecurePassword = $null
        }
    }

    Write-Host "`n========== PROVISIONING SUMMARY ==========" -ForegroundColor Cyan
    $Results | Format-Table Username, Department, Status, Details -AutoSize
    $CreatedCount = @($Results | Where-Object Status -eq 'Created').Count
    $SkippedCount = @($Results | Where-Object Status -eq 'Skipped').Count
    $FailedCount = @($Results | Where-Object Status -eq 'Failed').Count
    Write-Host "Created: $CreatedCount | Skipped: $SkippedCount | Failed: $FailedCount" -ForegroundColor Cyan

    Write-Host "`nDepartment account counts (accounts in each department OU):" -ForegroundColor Cyan
    $DepartmentCounts = foreach ($Department in $AllowedDepartments) {
        $OU = Get-ADOrganizationalUnit -Filter "Name -eq '$Department'" -SearchBase $BaseDN -SearchScope OneLevel -ErrorAction SilentlyContinue
        if ($OU) {
            $Count = @(Get-ADUser -SearchBase $OU[0].DistinguishedName -SearchScope OneLevel -Filter * -ErrorAction SilentlyContinue).Count
            [PSCustomObject]@{ Department=$Department; UserCount=$Count }
        }
    }
    $DepartmentCounts | Format-Table -AutoSize

    Write-Host 'Completed. Verify the accounts in Active Directory before using them.' -ForegroundColor Green
    Read-Host 'Press Enter to close' | Out-Null
}
catch {
    Write-Host "`nERROR: $($_.Exception.Message)" -ForegroundColor Red
    Read-Host 'Press Enter to close' | Out-Null
    exit 1
}
