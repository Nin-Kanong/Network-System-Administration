# ============================================
# NETLAB - CREATE AD SECURITY GROUPS
# AGDLP IMPLEMENTATION
# ============================================

Import-Module ActiveDirectory -ErrorAction Stop

$Domain = Get-ADDomain -ErrorAction Stop
$BaseDN = $Domain.DistinguishedName
$DomainName = $Domain.NetBIOSName

$CompanyDN = "OU=NetLab Company,$BaseDN"
$GroupsDN = "OU=Groups,$CompanyDN"

$GlobalOU = "OU=Global Groups,$GroupsDN"
$DomainLocalOU = "OU=Domain Local Groups,$GroupsDN"

# --------------------------------------------
# 1. Define Global Group memberships
# --------------------------------------------

$GlobalGroups = [ordered]@{

    GG_HR = @(
        "raphael.varane",
        "pepe"
    )

    GG_IT = @(
        "cristiano.ronaldo",
        "garett.bale"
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

# --------------------------------------------
# 2. Define Domain Local Groups
# --------------------------------------------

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

# --------------------------------------------
# 3. Check all employee accounts exist
# --------------------------------------------

$AllUsers = @(
    $GlobalGroups.Values | ForEach-Object { $_ } |
        Sort-Object -Unique
)

foreach ($Username in $AllUsers) {

    Get-ADUser -Identity $Username -ErrorAction Stop |
        Out-Null
}

Write-Host "All employee accounts verified." -ForegroundColor Green

# --------------------------------------------
# 4. Create Global Security Groups
# --------------------------------------------

foreach ($GroupName in $GlobalGroups.Keys) {

    $Group = Get-ADGroup -Identity $GroupName `
        -ErrorAction SilentlyContinue

    if (-not $Group) {

        New-ADGroup `
            -Name $GroupName `
            -SamAccountName $GroupName `
            -GroupScope Global `
            -GroupCategory Security `
            -Path $GlobalOU `
            -Description "NETLAB Global Security Group" `
            -ErrorAction Stop

        Write-Host "Created Global: $GroupName" `
            -ForegroundColor Green
    }
    else {

        if ($Group.GroupScope -ne "Global" -or
            $Group.GroupCategory -ne "Security") {
            throw "Existing group $GroupName has incorrect scope or category."
        }

        if ($Group.DistinguishedName -notlike "*$GlobalOU") {
            Move-ADObject -Identity $Group.DistinguishedName `
                -TargetPath $GlobalOU -ErrorAction Stop
        }

        Write-Host "Global group exists: $GroupName" `
            -ForegroundColor Yellow
    }
}

# --------------------------------------------
# 5. Add users to Global Groups
# --------------------------------------------

foreach ($GroupName in $GlobalGroups.Keys) {

    $Members = @(
        foreach ($Username in $GlobalGroups[$GroupName]) {
            Get-ADUser -Identity $Username -ErrorAction Stop
        }
    )

    Add-ADGroupMember `
        -Identity $GroupName `
        -Members $Members `
        -ErrorAction Stop

    Write-Host "Assigned members: $GroupName" `
        -ForegroundColor Green
}

# --------------------------------------------
# 6. Create Domain Local Security Groups
# --------------------------------------------

foreach ($GroupName in $DomainLocalGroups.Keys) {

    $Group = Get-ADGroup -Identity $GroupName `
        -ErrorAction SilentlyContinue

    if (-not $Group) {

        New-ADGroup `
            -Name $GroupName `
            -SamAccountName $GroupName `
            -GroupScope DomainLocal `
            -GroupCategory Security `
            -Path $DomainLocalOU `
            -Description "NETLAB Domain Local Permission Group" `
            -ErrorAction Stop

        Write-Host "Created Domain Local: $GroupName" `
            -ForegroundColor Green
    }
    else {

        if ($Group.GroupScope -ne "DomainLocal" -or
            $Group.GroupCategory -ne "Security") {
            throw "Existing group $GroupName has incorrect scope or category."
        }

        if ($Group.DistinguishedName -notlike "*$DomainLocalOU") {
            Move-ADObject -Identity $Group.DistinguishedName `
                -TargetPath $DomainLocalOU -ErrorAction Stop
        }

        Write-Host "Domain Local group exists: $GroupName" `
            -ForegroundColor Yellow
    }
}

# --------------------------------------------
# 7. Nest Global Groups inside Domain Local
# --------------------------------------------

foreach ($DLGroup in $DomainLocalGroups.Keys) {

    $GGGroup = $DomainLocalGroups[$DLGroup]

    $GlobalObject = Get-ADGroup -Identity $GGGroup `
        -ErrorAction Stop

    Add-ADGroupMember `
        -Identity $DLGroup `
        -Members $GlobalObject `
        -ErrorAction Stop

    Write-Host "$GGGroup nested into $DLGroup" `
        -ForegroundColor Green
}

# --------------------------------------------
# 8. Verify group creation
# --------------------------------------------

Write-Host "`n===== GLOBAL SECURITY GROUPS =====" `
    -ForegroundColor Cyan

Get-ADGroup -SearchBase $GlobalOU -Filter * |
    Select-Object Name, GroupScope, GroupCategory |
    Format-Table -AutoSize

Write-Host "`n===== DOMAIN LOCAL SECURITY GROUPS =====" `
    -ForegroundColor Cyan

Get-ADGroup -SearchBase $DomainLocalOU -Filter * |
    Select-Object Name, GroupScope, GroupCategory |
    Format-Table -AutoSize

Write-Host "`nALL GROUP OPERATIONS COMPLETED." `
    -ForegroundColor Green
