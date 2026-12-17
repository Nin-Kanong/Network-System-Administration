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
# ============================================================
# PROJECT: NETLAB COMPANY
# SCRIPT : Create-Users.ps1
# PURPOSE: CSV-Based Active Directory User Automation
# DOMAIN : netlab.com
# SERVER : DC01
# SHELL  : Windows PowerShell 5.1
# ============================================================

$ErrorActionPreference = "Stop"

# ------------------------------------------------------------
# 1. CONFIGURATION
# ------------------------------------------------------------

$CsvPath = "C:\AD-Automation\users.csv"
$ReportPath = "C:\AD-Automation\User-Creation-Report.csv"

# Existing test accounts will have their passwords reset
# to the values in users.csv when this is TRUE.
$ResetExistingPasswords = $true

$Departments = @(
    "HR",
    "IT",
    "Compliance",
    "Finance",
    "Marketing",
    "Sales"
)

# ------------------------------------------------------------
# 2. LOAD ACTIVE DIRECTORY MODULE
# ------------------------------------------------------------

Import-Module ActiveDirectory -ErrorAction Stop

$Domain = Get-ADDomain -ErrorAction Stop

if ($Domain.DNSRoot -ne "netlab.com") {
    throw "Incorrect domain. Expected netlab.com."
}

$DomainDN = $Domain.DistinguishedName
$DomainDNS = $Domain.DNSRoot

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host " NETLAB ACTIVE DIRECTORY AUTOMATION" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

Write-Host "Domain : $DomainDNS"
Write-Host "Server : $env:COMPUTERNAME"

# ------------------------------------------------------------
# 3. IMPORT CSV
# ------------------------------------------------------------

if (-not (Test-Path -LiteralPath $CsvPath)) {
    throw "CSV file not found: $CsvPath"
}

$Users = @(Import-Csv -LiteralPath $CsvPath)

if ($Users.Count -ne 18) {
    throw "Expected 18 users, found $($Users.Count)."
}

# ------------------------------------------------------------
# 4. VALIDATE CSV HEADERS
# ------------------------------------------------------------

$RequiredColumns = @(
    "FirstName",
    "LastName",
    "FullName",
    "SamAccountName",
    "Department",
    "JobTitle",
    "InitialPassword"
)

$ActualColumns = @($Users[0].PSObject.Properties.Name)

foreach ($Column in $RequiredColumns) {

    if ($Column -notin $ActualColumns) {
        throw "Missing CSV column: $Column"
    }
}

# ------------------------------------------------------------
# 5. VALIDATE USER DATA
# ------------------------------------------------------------

$Duplicates = @(
    $Users |
    Group-Object SamAccountName |
    Where-Object Count -gt 1
)

if ($Duplicates.Count -gt 0) {
    throw "Duplicate usernames found in CSV."
}

foreach ($User in $Users) {

    if (
        [string]::IsNullOrWhiteSpace($User.FirstName) -or
        [string]::IsNullOrWhiteSpace($User.FullName) -or
        [string]::IsNullOrWhiteSpace($User.SamAccountName) -or
        [string]::IsNullOrWhiteSpace($User.Department) -or
        [string]::IsNullOrWhiteSpace($User.JobTitle) -or
        [string]::IsNullOrWhiteSpace($User.InitialPassword)
    ) {
        throw "Missing required data for a CSV user."
    }

    if (
        $User.SamAccountName.Length -gt 20 -or
        $User.SamAccountName -notmatch '^[a-zA-Z0-9._-]+$'
    ) {
        throw "Invalid username: $($User.SamAccountName)"
    }

    if ($User.Department -notin $Departments) {
        throw "Unknown department: $($User.Department)"
    }

    if ($User.JobTitle -notin @("Manager", "Employee")) {
        throw "Invalid job title: $($User.JobTitle)"
    }

}

# ------------------------------------------------------------
# 6. CHECK DOMAIN PASSWORD POLICY
# ------------------------------------------------------------

$PasswordPolicy = Get-ADDefaultDomainPasswordPolicy

Write-Host "`nPassword Policy:" -ForegroundColor Cyan
Write-Host "Minimum length: $($PasswordPolicy.MinPasswordLength)"
Write-Host "Complexity: $($PasswordPolicy.ComplexityEnabled)"

$ShortPasswords = @(
    $Users |
    Where-Object {
        $_.InitialPassword.Length -lt $PasswordPolicy.MinPasswordLength
    }
)

if ($ShortPasswords.Count -gt 0) {

    Write-Host "`nPasswords below domain minimum:" -ForegroundColor Red

    $ShortPasswords |
    Select-Object SamAccountName,
        @{Name="Length"; Expression={$_.InitialPassword.Length}} |
    Format-Table -AutoSize

    throw "Password validation failed. No accounts have been processed."
}

if ($PasswordPolicy.ComplexityEnabled) {

    foreach ($User in $Users) {

        $Password = $User.InitialPassword
        $Types = 0

        if ($Password -cmatch '[A-Z]') { $Types++ }
        if ($Password -cmatch '[a-z]') { $Types++ }
        if ($Password -match '[0-9]') { $Types++ }
        if ($Password -match '[^a-zA-Z0-9]') { $Types++ }

        if ($Types -lt 3) {
            throw "Password complexity failed for $($User.SamAccountName)."
        }
    }
}

Write-Host "Password pre-check passed." -ForegroundColor Green

# ------------------------------------------------------------
# 7. CREATE DEPARTMENT OUs
# ------------------------------------------------------------

$DepartmentsDN = "OU=Departments,$DomainDN"

$ParentOU = Get-ADOrganizationalUnit `
    -Identity $DepartmentsDN `
    -ErrorAction SilentlyContinue

if (-not $ParentOU) {

    New-ADOrganizationalUnit `
        -Name "Departments" `
        -Path $DomainDN `
        -ProtectedFromAccidentalDeletion $true

    Write-Host "Created OU: Departments" -ForegroundColor Green
}

$OUPaths = @{}

foreach ($Department in $Departments) {

    $OUDN = "OU=$Department,$DepartmentsDN"

    $ExistingOU = Get-ADOrganizationalUnit `
        -Identity $OUDN `
        -ErrorAction SilentlyContinue

    if (-not $ExistingOU) {

        New-ADOrganizationalUnit `
            -Name $Department `
            -Path $DepartmentsDN `
            -ProtectedFromAccidentalDeletion $true

        Write-Host "Created OU: $Department" -ForegroundColor Green
    }
    else {

        Write-Host "OU already exists: $Department" -ForegroundColor Yellow
    }

    $OUPaths[$Department] = $OUDN
}

# ------------------------------------------------------------
# 8. MIGRATE TWO OLD TEST USERNAMES IF NECESSARY
# ------------------------------------------------------------

$LegacyMappings = @(
    [PSCustomObject]@{
        Old = "vieira.marcelo"
        New = "marcelo.vieira"
    },
    [PSCustomObject]@{
        Old = "pe.pe"
        New = "pepe"
    }
)

foreach ($Mapping in $LegacyMappings) {

    $OldUser = Get-ADUser `
        -Identity $Mapping.Old `
        -ErrorAction SilentlyContinue

    $NewUser = Get-ADUser `
        -Identity $Mapping.New `
        -ErrorAction SilentlyContinue

    if ($OldUser -and $NewUser) {
        throw "Both $($Mapping.Old) and $($Mapping.New) exist. Review them manually."
    }

    if ($OldUser -and -not $NewUser) {

        Set-ADUser `
            -Identity $OldUser `
            -SamAccountName $Mapping.New `
            -UserPrincipalName "$($Mapping.New)@$DomainDNS"

        Write-Host "Renamed old test account $($Mapping.Old) to $($Mapping.New)." -ForegroundColor Yellow
    }
}

# ------------------------------------------------------------
# 9. CREATE OR UPDATE USERS
# ------------------------------------------------------------

$Results = @()

foreach ($User in $Users) {

    $FirstName = $User.FirstName.Trim()
    $LastName = $User.LastName.Trim()
    $FullName = $User.FullName.Trim()
    $Sam = $User.SamAccountName.Trim()
    $Department = $User.Department.Trim()
    $Title = $User.JobTitle.Trim()
    $UPN = "$Sam@$DomainDNS"
    $TargetOU = $OUPaths[$Department]

    $SecurePassword = ConvertTo-SecureString `
        -String $User.InitialPassword `
        -AsPlainText `
        -Force

    try {

        $ExistingUser = Get-ADUser `
            -Identity $Sam `
            -Properties Name, DistinguishedName `
            -ErrorAction SilentlyContinue

        if ($ExistingUser) {

            # Reset an existing lab user's password when configured
            if ($ResetExistingPasswords) {

                Set-ADAccountPassword `
                    -Identity $ExistingUser `
                    -Reset `
                    -NewPassword $SecurePassword `
                    -ErrorAction Stop
            }

            # Update account attributes
            $SetParameters = @{
                Identity              = $ExistingUser
                GivenName             = $FirstName
                DisplayName           = $FullName
                SamAccountName        = $Sam
                UserPrincipalName     = $UPN
                Department            = $Department
                Title                 = $Title
                Description           = "NetLab test account - PowerShell automation"
                ChangePasswordAtLogon = $true
            }

            if ($LastName) {
                $SetParameters.Surname = $LastName
            }
            else {
                $SetParameters.Clear = @("sn")
            }

            Set-ADUser @SetParameters -ErrorAction Stop

            # Update the object name if necessary
            $UpdatedUser = Get-ADUser -Identity $Sam -Properties DistinguishedName

            if ($UpdatedUser.Name -ne $FullName) {

                Rename-ADObject `
                    -Identity $UpdatedUser.DistinguishedName `
                    -NewName $FullName `
                    -ErrorAction Stop
            }

            # Move account to the correct department OU
            $UpdatedUser = Get-ADUser -Identity $Sam -Properties DistinguishedName

            $CurrentParent = $UpdatedUser.DistinguishedName.Substring(
                $UpdatedUser.DistinguishedName.IndexOf(",") + 1
            )

            if ($CurrentParent -ne $TargetOU) {

                Move-ADObject `
                    -Identity $UpdatedUser.DistinguishedName `
                    -TargetPath $TargetOU `
                    -ErrorAction Stop
            }

            Enable-ADAccount -Identity $Sam -ErrorAction Stop

            if ($ResetExistingPasswords) {
                $Action = "Updated existing user and reset password"
            }
            else {
                $Action = "Updated existing user; password unchanged"
            }

            $Status = "Updated"

        }
        else {

            # Create a new AD user
            $NewUserParameters = @{
                Name                  = $FullName
                DisplayName           = $FullName
                GivenName             = $FirstName
                SamAccountName        = $Sam
                UserPrincipalName     = $UPN
                Department            = $Department
                Title                 = $Title
                Description           = "NetLab test account - PowerShell automation"
                Path                  = $TargetOU
                AccountPassword       = $SecurePassword
                Enabled               = $true
                ChangePasswordAtLogon = $true
            }

            if ($LastName) {
                $NewUserParameters.Surname = $LastName
            }

            New-ADUser @NewUserParameters -ErrorAction Stop

            $Action = "Created new user"
            $Status = "Created"
        }

        Write-Host "SUCCESS: $FullName [$Department]" -ForegroundColor Green

    }
    catch {

        $Action = "Failed"
        $Status = "Failed"

        Write-Host "ERROR: $Sam - $($_.Exception.Message)" -ForegroundColor Red
    }

    # Record results WITHOUT passwords
    $Results += [PSCustomObject]@{
        Status         = $Status
        Action         = $Action
        FullName       = $FullName
        SamAccountName = $Sam
        Department     = $Department
        JobTitle       = $Title
        UPN            = $UPN
    }
}

# ------------------------------------------------------------
# 10. EXPORT CREATION REPORT
# ------------------------------------------------------------

$Results |
Export-Csv `
    -Path $ReportPath `
    -NoTypeInformation `
    -Encoding UTF8

# ------------------------------------------------------------
# 11. FINAL SUMMARY
# ------------------------------------------------------------

$Created = @($Results | Where-Object Status -eq "Created").Count
$Updated = @($Results | Where-Object Status -eq "Updated").Count
$Failed = @($Results | Where-Object Status -eq "Failed").Count

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "       USER CREATION SUMMARY" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

Write-Host "Domain       : $DomainDNS"
Write-Host "Total users  : $($Users.Count)"
Write-Host "Created      : $Created" -ForegroundColor Green
Write-Host "Updated      : $Updated" -ForegroundColor Yellow
Write-Host "Failed       : $Failed" -ForegroundColor Red

Write-Host "`nReport saved to:"
Write-Host $ReportPath

Write-Host "`nACTIVE DIRECTORY AUTOMATION FINISHED." -ForegroundColor Cyan
```
<img width="1917" height="782" alt="image" src="https://github.com/user-attachments/assets/4f64b70a-992c-4d09-9278-ac8f3a3278fb" />



So in this I have script name `Create-Users.ps1`:

<img width="1026" height="621" alt="image" src="https://github.com/user-attachments/assets/7d53b69a-fc95-4641-9b93-5d15c1a8138b" />



In this you can use this or can use my script below.






----


## Automate PowerShell


In this I was input my powershell script into please you can download: https://github.com/Nin-Kanong/Network-System-Administration/blob/main/16.%20PowerShell%20Administration%20and%20Automation/04.%20Active%20Directory%20Automation/03.%20Create-Users/Create-Users-Interactive.ps1



Then in this I download it to my **Windows Server**:

<img width="966" height="618" alt="image" src="https://github.com/user-attachments/assets/7bff23eb-7170-4b08-b998-92f32a7a7da3" />



<img width="1397" height="681" alt="image" src="https://github.com/user-attachments/assets/768fc79e-cc1a-4781-ab97-1f023ce35644" />



Then execute it:
```ps1
Set-ExecutionPolicy -Scope Process Bypass -Force
```

<img width="817" height="87" alt="image" src="https://github.com/user-attachments/assets/51c370af-a96e-45db-8833-8c5dbc5c1a08" />


```ps1
& "$env:USERPROFILE\Desktop\Create-Users-Interactive.ps1"
```

Then select our user that we want to create:


<img width="1886" height="880" alt="image" src="https://github.com/user-attachments/assets/f4c1191b-74ad-4718-80e2-4232e610737a" />



<img width="1601" height="801" alt="image" src="https://github.com/user-attachments/assets/9dc0d5d0-956c-4dda-a33c-a9f5660d521a" />


The script asks:
```
New accounts to create: 18

Type CREATE to continue:
```

Type:
```
CREATE
```

<img width="766" height="872" alt="image" src="https://github.com/user-attachments/assets/2c6dfcf4-bfde-4d99-8257-b583af97661b" />



<img width="1445" height="882" alt="image" src="https://github.com/user-attachments/assets/1c5d572b-2efe-476a-8206-6ecf0c980787" />



Now we got successful.


Then fix this:

```ps1
Import-Module ActiveDirectory

# Get the domain distinguished name again
$BaseDN = (Get-ADDomain -ErrorAction Stop).DistinguishedName

# Verify domain DN
Write-Host "Domain DN: $BaseDN" -ForegroundColor Cyan

# Department list
$Departments = @(
    "HR",
    "IT",
    "Compliance",
    "Finance",
    "Marketing",
    "Sales"
)

# Count users in each department OU
$DepartmentCounts = foreach ($Department in $Departments) {

    $OUDN = "OU=$Department,$BaseDN"

    $OU = Get-ADOrganizationalUnit `
        -Identity $OUDN `
        -ErrorAction SilentlyContinue

    if ($OU) {

        $Count = @(
            Get-ADUser `
                -SearchBase $OU.DistinguishedName `
                -SearchScope OneLevel `
                -Filter *
        ).Count
    }
    else {
        $Count = 0
    }

    [PSCustomObject]@{
        Department = $Department
        UserCount  = $Count
    }
}

# Display results
$DepartmentCounts | Format-Table -AutoSize
```

<img width="755" height="816" alt="image" src="https://github.com/user-attachments/assets/cde14c87-6cf4-4603-8317-449ddd73d7c4" />


Now we got successful.


------------


## Verify all 18 users

```ps1
Get-ADUser -Filter * `
    -SearchBase (Get-ADDomain).DistinguishedName `
    -SearchScope Subtree `
    -Properties Department, Title |
Where-Object Department -in @(
    "HR", "IT", "Compliance",
    "Finance", "Marketing", "Sales"
) |
Select-Object Name, SamAccountName, Department, Title, Enabled |
Format-Table -AutoSize
```

<img width="595" height="495" alt="image" src="https://github.com/user-attachments/assets/07851691-61ad-42db-9126-14e45ede88e5" />




Now we got successful all.



<img width="825" height="537" alt="image" src="https://github.com/user-attachments/assets/bbcb6af8-b005-40ce-b11e-f6f4e5271858" />


-----




So in this I want strcutre like this:

```
netlab.com
│
├── Builtin
├── Computers
├── Domain Controllers
├── ForeignSecurityPrincipals
├── Managed Service Accounts
│
├── NetLab Company
│   │
│   └── Staff
│       ├── Compliance
│       ├── Finance
│       ├── HR
│       ├── IT
│       ├── Marketing
│       └── Sales
│
└── Users
```

**Fix it using one PowerShell script**

The script will:
- Create ``NetLab Company`` if it does not exist.
- Create `Staff`` inside it.
- Move our existing six department OUs into Staff.
- Preserve all 18 existing user accounts.
- Enable accidental-deletion protection on the department OUs.

<img width="696" height="442" alt="image" src="https://github.com/user-attachments/assets/4f181872-023a-425e-a4d8-c17e4c897678" />



Then open **PowerShell** oon **Windows Server**:
```ps1
Import-Module ActiveDirectory

$BaseDN = (Get-ADDomain).DistinguishedName

# Display department OUs at the domain root
Get-ADOrganizationalUnit `
    -SearchBase $BaseDN `
    -SearchScope OneLevel `
    -Filter * |
Select-Object Name, DistinguishedName
```

<img width="861" height="515" alt="image" src="https://github.com/user-attachments/assets/02336768-452d-40b6-89e4-49b69a253bb6" />




Then Move all six departments directly into Staff

```ps1
# ============================================
# NETLAB COMPANY - FINAL OU STRUCTURE
# ============================================

Import-Module ActiveDirectory -ErrorAction Stop

# Get domain information
$BaseDN = (Get-ADDomain).DistinguishedName

# Get existing company OU
$CompanyDN = "OU=NetLab Company,$BaseDN"

$Company = Get-ADOrganizationalUnit `
    -Identity $CompanyDN `
    -ErrorAction Stop

# Get existing Staff OU
$StaffDN = "OU=Staff,$($Company.DistinguishedName)"

$Staff = Get-ADOrganizationalUnit `
    -Identity $StaffDN `
    -ErrorAction Stop

# Department names
$Departments = @(
    "Compliance",
    "Finance",
    "HR",
    "IT",
    "Marketing",
    "Sales"
)

# Prepare and validate all moves before making changes
$MoveList = foreach ($Department in $Departments) {

    $SourceDN = "OU=$Department,$BaseDN"
    $TargetDN = "OU=$Department,$StaffDN"

    $Source = Get-ADOrganizationalUnit `
        -Identity $SourceDN `
        -ErrorAction SilentlyContinue

    $Target = Get-ADOrganizationalUnit `
        -Identity $TargetDN `
        -ErrorAction SilentlyContinue

    if ($Source -and $Target) {
        throw "Duplicate OU detected: $Department"
    }

    if (-not $Source -and -not $Target) {
        throw "Department OU missing: $Department"
    }

    if ($Target) {
        Write-Host "$Department is already in Staff." `
            -ForegroundColor Yellow
    }
    else {
        [PSCustomObject]@{
            Department = $Department
            Source = $Source
            TargetDN = $TargetDN
        }
    }
}

# Display planned changes
Write-Host "`n===== DEPARTMENTS TO MOVE =====" `
    -ForegroundColor Cyan

$MoveList |
    Select-Object Department |
    Format-Table -AutoSize

# Require confirmation
$ConfirmMove = Read-Host "Type MOVE to continue"

if ($ConfirmMove -cne "MOVE") {
    Write-Host "Operation cancelled." -ForegroundColor Yellow
    return
}

# Move existing department OUs
foreach ($Item in $MoveList) {

    $Department = $Item.Department
    $SourceDN = $Item.Source.DistinguishedName
    $TargetDN = $Item.TargetDN

    try {

        # Disable accidental deletion protection
        Set-ADOrganizationalUnit `
            -Identity $SourceDN `
            -ProtectedFromAccidentalDeletion $false `
            -ErrorAction Stop

        # Move the complete OU, including its contents
        Move-ADObject `
            -Identity $SourceDN `
            -TargetPath $Staff.DistinguishedName `
            -Confirm:$false `
            -ErrorAction Stop

        # Protect the OU again after moving
        Set-ADOrganizationalUnit `
            -Identity $TargetDN `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "Successfully moved: $Department" `
            -ForegroundColor Green
    }
    catch {

        Write-Host "Problem moving $Department : $_" `
            -ForegroundColor Red

        # Restore protection at whichever location it now occupies
        $AtTarget = Get-ADOrganizationalUnit `
            -Identity $TargetDN `
            -ErrorAction SilentlyContinue

        if ($AtTarget) {
            Set-ADOrganizationalUnit `
                -Identity $TargetDN `
                -ProtectedFromAccidentalDeletion $true
        }
        else {
            $AtSource = Get-ADOrganizationalUnit `
                -Identity $SourceDN `
                -ErrorAction SilentlyContinue

            if ($AtSource) {
                Set-ADOrganizationalUnit `
                    -Identity $SourceDN `
                    -ProtectedFromAccidentalDeletion $true
            }
        }

        throw
    }
}

Write-Host "`nOU RESTRUCTURING COMPLETED." `
    -ForegroundColor Green
```

Then when promt shwo type:
```
MOVE
```


<img width="822" height="867" alt="image" src="https://github.com/user-attachments/assets/4c075d24-a1fb-418f-b17a-f1a44c4c976f" />



<img width="885" height="883" alt="image" src="https://github.com/user-attachments/assets/037d5053-0022-47e4-9e3a-135be3cc44ca" />


Now we completed.


---




Then go to **ADUC**:


<img width="940" height="475" alt="image" src="https://github.com/user-attachments/assets/c61a9075-e956-40da-a3df-d6db33a1dd3d" />



Now we got successful.


----

