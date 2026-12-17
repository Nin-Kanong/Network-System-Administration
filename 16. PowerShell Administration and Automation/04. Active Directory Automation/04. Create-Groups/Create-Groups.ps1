# ==================================================
# NETLAB COMPANY - GROUP CREATION AND AGDLP
# ==================================================

$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory -ErrorAction Stop

# 1. Locate the existing OUs
$Domain = Get-ADDomain -ErrorAction Stop
$BaseDN = $Domain.DistinguishedName
$NetBIOS = $Domain.NetBIOSName

$Company = Get-ADOrganizationalUnit `
    -Identity "OU=NetLab Company,$BaseDN" `
    -ErrorAction Stop

$GroupsOU = Get-ADOrganizationalUnit `
    -Identity "OU=Groups,$($Company.DistinguishedName)" `
    -ErrorAction Stop

$GlobalOU = Get-ADOrganizationalUnit `
    -Identity "OU=Global Groups,$($GroupsOU.DistinguishedName)" `
    -ErrorAction Stop

$DomainLocalOU = Get-ADOrganizationalUnit `
    -Identity "OU=Domain Local Groups,$($GroupsOU.DistinguishedName)" `
    -ErrorAction Stop

# 2. Exact Global Group membership
$GlobalGroups = [ordered]@{

    GG_HR = @("raphael.varane","pepe")

    GG_IT = @("cristiano.ronaldo","gareth.bale")

    GG_Finance = @("luka.modric","dani.carvajal")

    GG_Compliance = @("casemiro","karim.benzema")

    GG_Marketing = @("lucas.vazquez","kylian.mbappe")

    GG_Sales = @("yan.diomande","james.rodriguez")

    GG_General = @(
        "raphael.varane","pepe",
        "cristiano.ronaldo","gareth.bale",
        "luka.modric","dani.carvajal",
        "casemiro","karim.benzema",
        "lucas.vazquez","kylian.mbappe",
        "yan.diomande","james.rodriguez"
    )

    GG_Management = @(
        "sergio.ramos","marcelo.vieira",
        "keylor.navas","toni.kroos",
        "mesut.ozil","zinedine.zidane"
    )
}

# 3. Domain Local nesting
$DomainLocalGroups = [ordered]@{
    DL_HR_Modify         = "GG_HR"
    DL_IT_Modify         = "GG_IT"
    DL_Finance_Modify    = "GG_Finance"
    DL_Compliance_Modify = "GG_Compliance"
    DL_Marketing_Modify  = "GG_Marketing"
    DL_Sales_Modify      = "GG_Sales"
    DL_General_Modify    = "GG_General"
    DL_Management_Modify = "GG_Management"
}

# 4. Validate all 18 accounts before changing groups
$UserCache = @{}

$AllUsernames = @(
    $GlobalGroups.Values |
        ForEach-Object { $_ } |
        Sort-Object -Unique
)

if ($AllUsernames.Count -ne 18) {
    throw "Expected exactly 18 unique employee accounts."
}

foreach ($Username in $AllUsernames) {

    $UserCache[$Username] = Get-ADUser `
        -Identity $Username `
        -ErrorAction Stop
}

Write-Host "Verified all 18 users." -ForegroundColor Green

# 5. Helper: create or find groups
function Ensure-LabGroup {

    param(
        [string]$Name,
        [ValidateSet("Global","DomainLocal")]
        [string]$Scope,
        [string]$TargetOU
    )

    $Matches = @(
        Get-ADGroup `
            -LDAPFilter "(sAMAccountName=$Name)" `
            -SearchBase $BaseDN `
            -SearchScope Subtree `
            -ErrorAction Stop
    )

    if ($Matches.Count -gt 1) {
        throw "Duplicate group accounts found: $Name"
    }

    if ($Matches.Count -eq 0) {

        New-ADGroup `
            -Name $Name `
            -SamAccountName $Name `
            -GroupScope $Scope `
            -GroupCategory Security `
            -Path $TargetOU `
            -Description "NETLAB $Scope Security Group" `
            -ErrorAction Stop

        Write-Host "Created: $Name" -ForegroundColor Green
    }
    else {

        $Group = $Matches[0]

        if ($Group.GroupScope.ToString() -ne $Scope -or
            $Group.GroupCategory.ToString() -ne "Security") {

            throw "Incorrect group scope or type: $Name"
        }

        $ExpectedParent = $Group.DistinguishedName.Substring(
            $Group.DistinguishedName.IndexOf(",") + 1
        )

        if ($ExpectedParent -ine $TargetOU) {

            Move-ADObject `
                -Identity $Group.DistinguishedName `
                -TargetPath $TargetOU `
                -ErrorAction Stop
        }

        Write-Host "Verified: $Name" -ForegroundColor Yellow
    }

    return Get-ADGroup -Identity $Name -ErrorAction Stop
}

# 6. Create or verify the eight Global Groups
$GlobalGroupObjects = @{}

foreach ($Name in $GlobalGroups.Keys) {

    $GlobalGroupObjects[$Name] = Ensure-LabGroup `
        -Name $Name `
        -Scope "Global" `
        -TargetOU $GlobalOU.DistinguishedName
}

# 7. Create or verify the eight Domain Local Groups
$DomainLocalObjects = @{}

foreach ($Name in $DomainLocalGroups.Keys) {

    $DomainLocalObjects[$Name] = Ensure-LabGroup `
        -Name $Name `
        -Scope "DomainLocal" `
        -TargetOU $DomainLocalOU.DistinguishedName
}

# 8. Add missing users to Global Groups
foreach ($GroupName in $GlobalGroups.Keys) {

    $Group = $GlobalGroupObjects[$GroupName]

    $ExistingSIDs = @(
        Get-ADGroupMember -Identity $Group |
            ForEach-Object { $_.SID.Value }
    )

    $MissingMembers = @(
        foreach ($Username in $GlobalGroups[$GroupName]) {

            $User = $UserCache[$Username]

            if ($User.SID.Value -notin $ExistingSIDs) {
                $User
            }
        }
    )

    if ($MissingMembers.Count -gt 0) {

        Add-ADGroupMember `
            -Identity $Group `
            -Members $MissingMembers `
            -ErrorAction Stop
    }

    Write-Host "Membership verified: $GroupName" `
        -ForegroundColor Green
}

# 9. Nest Global Groups into Domain Local Groups
foreach ($DLName in $DomainLocalGroups.Keys) {

    $GGName = $DomainLocalGroups[$DLName]

    $GG = $GlobalGroupObjects[$GGName]
    $DL = $DomainLocalObjects[$DLName]

    $CurrentSIDs = @(
        Get-ADGroupMember -Identity $DL |
            ForEach-Object { $_.SID.Value }
    )

    if ($GG.SID.Value -notin $CurrentSIDs) {

        Add-ADGroupMember `
            -Identity $DL `
            -Members $GG `
            -ErrorAction Stop
    }

    Write-Host "$GGName -> $DLName" -ForegroundColor Green
}

# 10. Final verification
Write-Host "`n===== GLOBAL GROUPS =====" -ForegroundColor Cyan

Get-ADGroup -SearchBase $GlobalOU.DistinguishedName `
    -SearchScope OneLevel -Filter * |
Select-Object Name, GroupScope, GroupCategory |
Format-Table -AutoSize

Write-Host "`n===== DOMAIN LOCAL GROUPS =====" -ForegroundColor Cyan

Get-ADGroup -SearchBase $DomainLocalOU.DistinguishedName `
    -SearchScope OneLevel -Filter * |
Select-Object Name, GroupScope, GroupCategory |
Format-Table -AutoSize

Write-Host "`n===== GROUP CREATION COMPLETED =====" `
    -ForegroundColor Green
