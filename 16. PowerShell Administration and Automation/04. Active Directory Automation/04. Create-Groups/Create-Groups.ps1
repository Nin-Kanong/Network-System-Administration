# ==================================================
# NETLAB COMPANY - ACTIVE DIRECTORY GROUP MANAGEMENT
# AGDLP IMPLEMENTATION
# Windows Server 2025
# ==================================================

$ErrorActionPreference = "Stop"

Import-Module ActiveDirectory -ErrorAction Stop

# ------------------------------------------
# 1. DOMAIN CONFIGURATION
# ------------------------------------------

$Domain = Get-ADDomain -ErrorAction Stop
$BaseDN = $Domain.DistinguishedName

$CompanyDN = "OU=NetLab Company,$BaseDN"
$StaffDN = "OU=Staff,$CompanyDN"

$GroupsDN = "OU=Groups,$CompanyDN"
$OldGroupsDN = "OU=Groups,$StaffDN"

$GlobalOU = "OU=Global Groups,$GroupsDN"
$DomainLocalOU = "OU=Domain Local Groups,$GroupsDN"

# Verify main OUs
Get-ADOrganizationalUnit -Identity $CompanyDN -ErrorAction Stop |
    Out-Null

Get-ADOrganizationalUnit -Identity $StaffDN -ErrorAction Stop |
    Out-Null

# ------------------------------------------
# 2. FIX GROUPS OU LOCATION
# ------------------------------------------

$OldGroups = Get-ADOrganizationalUnit `
    -Identity $OldGroupsDN `
    -ErrorAction SilentlyContinue

$ExistingGroups = Get-ADOrganizationalUnit `
    -Identity $GroupsDN `
    -ErrorAction SilentlyContinue

if ($OldGroups -and $ExistingGroups) {
    throw "Groups OUs exist in both locations. Resolve duplicates manually."
}

if ($OldGroups) {

    if ($OldGroups.ProtectedFromAccidentalDeletion) {
        Set-ADOrganizationalUnit `
            -Identity $OldGroupsDN `
            -ProtectedFromAccidentalDeletion $false
    }

    Move-ADObject `
        -Identity $OldGroupsDN `
        -TargetPath $CompanyDN `
        -Confirm:$false `
        -ErrorAction Stop

    Write-Host "Moved Groups OU beside Staff." -ForegroundColor Green
}
elseif (-not $ExistingGroups) {

    New-ADOrganizationalUnit `
        -Name "Groups" `
        -Path $CompanyDN `
        -ProtectedFromAccidentalDeletion $true `
        -ErrorAction Stop

    Write-Host "Created Groups OU." -ForegroundColor Green
}

# Reprotect Groups OU
Set-ADOrganizationalUnit `
    -Identity $GroupsDN `
    -ProtectedFromAccidentalDeletion $true

# ------------------------------------------
# 3. CREATE CHILD GROUP OUs
# ------------------------------------------

foreach ($Name in @("Global Groups", "Domain Local Groups")) {

    $Path = "OU=$Name,$GroupsDN"

    $ExistingOU = Get-ADOrganizationalUnit `
        -Identity $Path `
        -ErrorAction SilentlyContinue

    if (-not $ExistingOU) {

        New-ADOrganizationalUnit `
            -Name $Name `
            -Path $GroupsDN `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "Created OU: $Name" -ForegroundColor Green
    }
}

# ------------------------------------------
# 4. DEFINE GLOBAL GROUP MEMBERS
# ------------------------------------------

$GlobalGroups = [ordered]@{

    GG_HR = @(
        "raphael.varane",
        "pepe"
    )

    GG_IT = @(
        "cristiano.ronaldo",
        "gareth.bale"
    )

    GG_Finance = @(
        "luka.modric",
        "dani.carvajal"
    )

    GG_Compliance = @(
        "casemiro",
        "karim.benzema"
    )

    GG_Marketing = @(
        "lucas.vazquez",
        "kylian.mbappe"
    )

    GG_Sales = @(
        "yan.diomande",
        "james.rodriguez"
    )

    GG_General = @(
        "raphael.varane",
        "pepe",
        "cristiano.ronaldo",
        "gareth.bale",
        "luka.modric",
        "dani.carvajal",
        "casemiro",
        "karim.benzema",
        "lucas.vazquez",
        "kylian.mbappe",
        "yan.diomande",
        "james.rodriguez"
    )

    GG_Management = @(
        "sergio.ramos",
        "marcelo.vieira",
        "keylor.navas",
        "toni.kroos",
        "mesut.ozil",
        "zinedine.zidane"
    )
}

# ------------------------------------------
# 5. DEFINE DOMAIN LOCAL GROUPS
# ------------------------------------------

$DomainLocalGroups = [ordered]@{

    DL_HR_Modify = "GG_HR"
    DL_IT_Modify = "GG_IT"
    DL_Finance_Modify = "GG_Finance"
    DL_Compliance_Modify = "GG_Compliance"
    DL_Marketing_Modify = "GG_Marketing"
    DL_Sales_Modify = "GG_Sales"
    DL_General_Modify = "GG_General"
    DL_Management_Modify = "GG_Management"
}

# ------------------------------------------
# 6. VALIDATE ALL USER ACCOUNTS
# ------------------------------------------

Write-Host "`nValidating AD users..." -ForegroundColor Cyan

$ResolvedUsers = @{}

$AllUsernames = @(
    $GlobalGroups.Values |
        ForEach-Object { $_ } |
        Sort-Object -Unique
)

foreach ($Username in $AllUsernames) {

    $User = Get-ADUser `
        -Identity $Username `
        -ErrorAction Stop

    $ResolvedUsers[$Username] = $User

    Write-Host "Verified: $Username" -ForegroundColor Green
}

if ($ResolvedUsers.Count -ne 18) {
    throw "Expected 18 employees, found $($ResolvedUsers.Count)."
}

Write-Host "All 18 accounts verified." -ForegroundColor Green

# ------------------------------------------
# 7. CREATE OR VERIFY GLOBAL GROUPS
# ------------------------------------------

foreach ($GroupName in $GlobalGroups.Keys) {

    $Existing = @(
        Get-ADGroup `
            -LDAPFilter "(sAMAccountName=$GroupName)" `
            -SearchBase $BaseDN `
            -SearchScope Subtree
    )

    if ($Existing.Count -gt 1) {
        throw "Duplicate AD group: $GroupName"
    }

    if ($Existing.Count -eq 0) {

        New-ADGroup `
            -Name $GroupName `
            -SamAccountName $GroupName `
            -GroupScope Global `
            -GroupCategory Security `
            -Path $GlobalOU `
            -Description "NETLAB Global Security Group" `
            -ErrorAction Stop

        Write-Host "Created: $GroupName" -ForegroundColor Green
    }
    else {

        $Group = $Existing[0]

        if ($Group.GroupScope -ne "Global" -or
            $Group.GroupCategory -ne "Security") {

            throw "Incorrect group configuration: $GroupName"
        }

        if ($Group.DistinguishedName -ine "CN=$GroupName,$GlobalOU") {

            Move-ADObject `
                -Identity $Group.DistinguishedName `
                -TargetPath $GlobalOU `
                -ErrorAction Stop
        }

        Write-Host "Verified: $GroupName" -ForegroundColor Yellow
    }
}

# ------------------------------------------
# 8. ASSIGN USERS TO GLOBAL GROUPS
# ------------------------------------------

foreach ($GroupName in $GlobalGroups.Keys) {

    $Group = Get-ADGroup `
        -Identity $GroupName `
        -ErrorAction Stop

    $CurrentMembers = @(
        Get-ADGroupMember -Identity $Group |
            ForEach-Object { $_.SID.Value }
    )

    $ToAdd = @(
        foreach ($Username in $GlobalGroups[$GroupName]) {

            $User = $ResolvedUsers[$Username]

            if ($User.SID.Value -notin $CurrentMembers) {
                $User
            }
        }
    )

    if ($ToAdd.Count -gt 0) {

        Add-ADGroupMember `
            -Identity $Group `
            -Members $ToAdd `
            -ErrorAction Stop
    }

    Write-Host "Membership verified: $GroupName" `
        -ForegroundColor Green
}

# ------------------------------------------
# 9. CREATE OR VERIFY DOMAIN LOCAL GROUPS
# ------------------------------------------

foreach ($GroupName in $DomainLocalGroups.Keys) {

    $Existing = @(
        Get-ADGroup `
            -LDAPFilter "(sAMAccountName=$GroupName)" `
            -SearchBase $BaseDN `
            -SearchScope Subtree
    )

    if ($Existing.Count -gt 1) {
        throw "Duplicate AD group: $GroupName"
    }

    if ($Existing.Count -eq 0) {

        New-ADGroup `
            -Name $GroupName `
            -SamAccountName $GroupName `
            -GroupScope DomainLocal `
            -GroupCategory Security `
            -Path $DomainLocalOU `
            -Description "NETLAB Domain Local Permission Group" `
            -ErrorAction Stop

        Write-Host "Created: $GroupName" -ForegroundColor Green
    }
    else {

        $Group = $Existing[0]

        if ($Group.GroupScope -ne "DomainLocal" -or
            $Group.GroupCategory -ne "Security") {

            throw "Incorrect group configuration: $GroupName"
        }

        if ($Group.DistinguishedName -ine "CN=$GroupName,$DomainLocalOU") {

            Move-ADObject `
                -Identity $Group.DistinguishedName `
                -TargetPath $DomainLocalOU `
                -ErrorAction Stop
        }

        Write-Host "Verified: $GroupName" -ForegroundColor Yellow
    }
}

# ------------------------------------------
# 10. NEST GLOBAL GROUPS
# ------------------------------------------

foreach ($DLGroup in $DomainLocalGroups.Keys) {

    $GGGroup = $DomainLocalGroups[$DLGroup]

    $GlobalObject = Get-ADGroup `
        -Identity $GGGroup `
        -ErrorAction Stop

    $DomainLocalObject = Get-ADGroup `
        -Identity $DLGroup `
        -ErrorAction Stop

    $CurrentMembers = @(
        Get-ADGroupMember -Identity $DomainLocalObject |
            ForEach-Object { $_.SID.Value }
    )

    if ($GlobalObject.SID.Value -notin $CurrentMembers) {

        Add-ADGroupMember `
            -Identity $DomainLocalObject `
            -Members $GlobalObject `
            -ErrorAction Stop
    }

    Write-Host "$GGGroup -> $DLGroup" -ForegroundColor Green
}

# ------------------------------------------
# 11. FINAL VERIFICATION
# ------------------------------------------

Write-Host "`n===== GLOBAL GROUPS =====" -ForegroundColor Cyan

Get-ADGroup `
    -SearchBase $GlobalOU `
    -SearchScope OneLevel `
    -Filter * |
Select-Object Name, GroupScope, GroupCategory |
Format-Table -AutoSize

Write-Host "`n===== DOMAIN LOCAL GROUPS =====" -ForegroundColor Cyan

Get-ADGroup `
    -SearchBase $DomainLocalOU `
    -SearchScope OneLevel `
    -Filter * |
Select-Object Name, GroupScope, GroupCategory |
Format-Table -AutoSize

Write-Host "`n===== GROUP OPERATION COMPLETED =====" `
    -ForegroundColor Green
