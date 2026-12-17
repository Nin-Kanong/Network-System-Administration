<h1 align="center"> Create Users </h1>



---


## Preparation for create users


So in this I have file `.csv`.


[Users.csv](https://github.com/user-attachments/files/36508064/Users.csv)



<img width="1273" height="707" alt="image" src="https://github.com/user-attachments/assets/68ac8e6f-5b8d-4fad-a1cc-c8245d00e51c" />


```
FullName,GivenName,Surname,SamAccountName,Department,Title,InitialPassword
Sergio Ramos,Sergio,Ramos,sergio.ramos,HR,Manager,@R44m00s!
Raphael Varane,Raphael,Varane,raphael.varane,HR,Employee,@V4r4n3!
Pepe,Pepe,,pepe,HR,Employee,@p33p33
Marcelo Vieira,Marcelo,Vieira,marcelo.vieira,IT,Manager,@M4rc310
Cristiano Ronaldo,Cristiano,Ronaldo,cristiano.ronaldo,IT,Employee,@R0n41d0
Gareth Bale,Gareth,Bale,gareth.bale,IT,Employee,@B44l33!
Keylor Navas,Keylor,Navas,keylor.navas,Compliance,Manager,@N44v44s!
Casemiro,Casemiro,,casemiro,Compliance,Employee,@C4s3m1r0!
Karim Benzema,Karim,Benzema,karim.benzema,Compliance,Employee,@B3nz3m4!
Toni Kroos,Toni,Kroos,toni.kroos,Finance,Manager,@Kr00s!
Luka Modric,Luka,Modric,luka.modric,Finance,Employee,@M0dr1c!
Dani Carvajal,Dani,Carvajal,dani.carvajal,Finance,Employee,@C4rv4j4l!
Mesut Ozil,Mesut,Ozil,mesut.ozil,Marketing,Manager,@M3sut0z1l
Lucas Vazquez,Lucas,Vazquez,lucas.vazquez,Marketing,Employee,@V4zqu3z
Kylian Mbappe,Kylian,Mbappe,kylian.mbappe,Marketing,Employee,@Mb4pp3
Zinedine Zidane,Zinedine,Zidane,zinedine.zidane,Sales,Manager,@Z1d4n3
Yan Diomande,Yan,Diomande,yan.diomande,Sales,Employee,@D10m4nd3
James Rodriguez,James,Rodriguez,james.rodriguez,Sales,Employee,@R0dr1gu3z
```




----


## Powershell Script for create users



```ps1
#requires -Modules ActiveDirectory
# Windows Server 2025 | NETLAB.COM | Bulk user provisioning from CSV
# LAB ONLY: Users.csv contains plain-text test passwords. Keep it private.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    # The script is stored in <project-root>\Scripts\02-ActiveDirectory.
    $ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
    $CsvPath = Join-Path $ProjectRoot 'CSV\Users.csv'

    if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {
        throw "CSV file not found: $CsvPath"
    }

    $Domain = Get-ADDomain -ErrorAction Stop
    if ($Domain.DNSRoot -ne 'netlab.com') {
        throw "Connected domain is '$($Domain.DNSRoot)', not netlab.com. Stopping."
    }

    $Users = @(Import-Csv -LiteralPath $CsvPath -ErrorAction Stop)
    if ($Users.Count -ne 18) {
        throw "Expected 18 CSV records; found $($Users.Count). Check Users.csv before continuing."
    }

    $RequiredColumns = @(
        'FullName', 'GivenName', 'Surname', 'SamAccountName',
        'Department', 'Title', 'InitialPassword'
    )
    $ActualColumns = @($Users[0].PSObject.Properties.Name)
    $MissingColumns = @($RequiredColumns | Where-Object { $_ -notin $ActualColumns })
    if ($MissingColumns.Count -gt 0) {
        throw "Missing CSV columns: $($MissingColumns -join ', ')"
    }

    $AllowedDepartments = @('HR', 'IT', 'Compliance', 'Finance', 'Marketing', 'Sales')
    foreach ($User in $Users) {
        foreach ($Field in @('FullName', 'GivenName', 'SamAccountName', 'Department', 'Title', 'InitialPassword')) {
            if ([string]::IsNullOrWhiteSpace([string]$User.$Field)) {
                throw "A required field '$Field' is blank for a CSV record."
            }
        }
        if ($User.Department -notin $AllowedDepartments) {
            throw "Unsupported department '$($User.Department)' for $($User.SamAccountName)."
        }
        if ($User.SamAccountName.Length -gt 20 -or $User.SamAccountName -notmatch '^[a-zA-Z0-9._-]+$') {
            throw "Invalid sAMAccountName: $($User.SamAccountName)"
        }
        if ($User.InitialPassword.Length -lt 1) {
            throw "An initial password is missing for $($User.SamAccountName)."
        }
    }

    $DuplicateSam = @($Users | Group-Object SamAccountName | Where-Object Count -gt 1)
    if ($DuplicateSam.Count -gt 0) {
        throw "Duplicate usernames in CSV: $($DuplicateSam.Name -join ', ')"
    }

    # Check the domain's actual minimum password length before making changes.
    $PasswordPolicy = Get-ADDefaultDomainPasswordPolicy -ErrorAction Stop
    $TooShort = @($Users | Where-Object { $_.InitialPassword.Length -lt $PasswordPolicy.MinPasswordLength })
    if ($TooShort.Count -gt 0) {
        $Names = ($TooShort | ForEach-Object { "$($_.SamAccountName) ($($_.InitialPassword.Length) characters)" }) -join ', '
        throw "Domain minimum password length is $($PasswordPolicy.MinPasswordLength). These supplied test passwords are too short: $Names. Do not weaken policy just to bypass this check."
    }

    # Confirm that no requested UPN is already assigned to a different account.
    foreach ($User in $Users) {
        $UPN = "$($User.SamAccountName)@$($Domain.DNSRoot)"
        $UPNOwner = Get-ADUser -LDAPFilter "(userPrincipalName=$UPN)" -Properties SamAccountName -ErrorAction SilentlyContinue
        if ($UPNOwner -and $UPNOwner.SamAccountName -ne $User.SamAccountName) {
            throw "UPN $UPN already belongs to another account ($($UPNOwner.SamAccountName))."
        }
    }

    Write-Host "Pre-checks passed for $($Users.Count) users in $($Domain.DNSRoot)." -ForegroundColor Green
    Write-Host "Domain minimum password length: $($PasswordPolicy.MinPasswordLength)" -ForegroundColor Cyan
    Write-Host 'The CSV contains plain-text lab passwords. Do not commit it to GitHub.' -ForegroundColor Yellow
    Write-Host 'Existing matching accounts will be moved/updated and their passwords reset from the CSV.' -ForegroundColor Yellow

    # Create the six department OUs under the domain root if they do not exist.
    $BaseDN = $Domain.DistinguishedName
    $OUMap = @{}

    foreach ($Department in $AllowedDepartments) {
        $ExistingOU = Get-ADOrganizationalUnit `
            -LDAPFilter "(ou=$Department)" `
            -SearchBase $BaseDN `
            -SearchScope OneLevel `
            -ErrorAction SilentlyContinue

        if ($ExistingOU) {
            $OU = $ExistingOU | Select-Object -First 1
            Write-Host "OU already exists: $Department" -ForegroundColor DarkYellow
        }
        else {
            $OU = New-ADOrganizationalUnit `
                -Name $Department `
                -Path $BaseDN `
                -ProtectedFromAccidentalDeletion $true `
                -PassThru `
                -ErrorAction Stop
            Write-Host "Created OU: $Department" -ForegroundColor Green
        }

        $OUMap[$Department] = $OU.DistinguishedName
    }

    # Create new users or align existing lab accounts with the CSV records.
    $Results = foreach ($User in $Users) {
        $Sam = $User.SamAccountName
        $UPN = "$Sam@$($Domain.DNSRoot)"
        $TargetOU = $OUMap[$User.Department]
        $SecurePassword = ConvertTo-SecureString -String $User.InitialPassword -AsPlainText -Force
        $ExistingUser = Get-ADUser -Identity $Sam -Properties DistinguishedName -ErrorAction SilentlyContinue

        if ($ExistingUser) {
            # Move an existing lab account to the requested department OU if needed.
            if ($ExistingUser.DistinguishedName -notlike "*,$TargetOU") {
                Move-ADObject -Identity $ExistingUser.DistinguishedName -TargetPath $TargetOU -ErrorAction Stop
            }

            $SetParams = @{
                Identity = $Sam
                GivenName = $User.GivenName
                DisplayName = $User.FullName
                Department = $User.Department
                Title = $User.Title
                UserPrincipalName = $UPN
                ErrorAction = 'Stop'
            }

            if ([string]::IsNullOrWhiteSpace([string]$User.Surname)) {
                Set-ADUser @SetParams -Clear 'sn'
            }
            else {
                Set-ADUser @SetParams -Surname $User.Surname
            }

            # This lab intentionally resets existing accounts to the CSV test password.
            Set-ADAccountPassword -Identity $Sam -Reset -NewPassword $SecurePassword -ErrorAction Stop
            Enable-ADAccount -Identity $Sam -ErrorAction Stop
            Set-ADUser -Identity $Sam -ChangePasswordAtLogon $false -PasswordNeverExpires $false -ErrorAction Stop

            [PSCustomObject]@{ Name = $User.FullName; Username = $Sam; Department = $User.Department; Action = 'Updated and password reset' }
        }
        else {
            $NewParams = @{
                Name = $User.FullName
                GivenName = $User.GivenName
                DisplayName = $User.FullName
                SamAccountName = $Sam
                UserPrincipalName = $UPN
                Department = $User.Department
                Title = $User.Title
                Path = $TargetOU
                AccountPassword = $SecurePassword
                Enabled = $true
                ChangePasswordAtLogon = $false
                PasswordNeverExpires = $false
                ErrorAction = 'Stop'
            }

            if (-not [string]::IsNullOrWhiteSpace([string]$User.Surname)) {
                $NewParams.Surname = $User.Surname
            }

            New-ADUser @NewParams
            [PSCustomObject]@{ Name = $User.FullName; Username = $Sam; Department = $User.Department; Action = 'Created' }
        }
    }

    Write-Host "`nUSER PROVISIONING RESULTS" -ForegroundColor Green
    $Results | Sort-Object Department, Username | Format-Table -AutoSize

    Write-Host "`nDEPARTMENT COUNTS" -ForegroundColor Cyan
    $DepartmentSummary = foreach ($Department in $AllowedDepartments) {
        $Count = @(Get-ADUser -SearchBase $OUMap[$Department] -SearchScope OneLevel -Filter *).Count
        [PSCustomObject]@{ Department = $Department; UserCount = $Count }
    }
    $DepartmentSummary | Format-Table -AutoSize

    Write-Host 'Provisioning completed. No passwords were written to the console or a log.' -ForegroundColor Green
}
catch {
    Write-Error $_
    throw
}
```
<img width="1917" height="782" alt="image" src="https://github.com/user-attachments/assets/4f64b70a-992c-4d09-9278-ac8f3a3278fb" />



So in this I have script name `Create-Users.ps1`:

<img width="1026" height="621" alt="image" src="https://github.com/user-attachments/assets/7d53b69a-fc95-4641-9b93-5d15c1a8138b" />



In this 






----































