<h1 align="center"> Create-Groups </h1>



---



### Active Directory Security Group Structure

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
│   ├── Staff
│   │   ├── Compliance
│   │   ├── Finance
│   │   ├── HR
│   │   ├── IT
│   │   ├── Marketing
│   │   └── Sales
│   │
│   └── Groups
│       │
│       ├── Global Groups
│       │   ├── GG_HR
│       │   ├── GG_IT
│       │   ├── GG_Finance
│       │   ├── GG_Compliance
│       │   ├── GG_Marketing
│       │   ├── GG_Sales
│       │   ├── GG_General
│       │   └── GG_Management
│       │
│       └── Domain Local Groups
│           ├── DL_HR_Modify
│           ├── DL_IT_Modify
│           ├── DL_Finance_Modify
│           ├── DL_Compliance_Modify
│           ├── DL_Marketing_Modify
│           ├── DL_Sales_Modify
│           ├── DL_General_Modify
│           └── DL_Management_Modify
│
└── Users
```


<img width="4032" height="1444" alt="image" src="https://github.com/user-attachments/assets/a6d57feb-a9a6-494a-9b91-618bb57cc60d" />



----



### Prepare the Groups OU


Run this **PowerShell** code. It moves the existing Groups OU if necessary and creates its two sub-OUs.

```ps1
Import-Module ActiveDirectory -ErrorAction Stop

$BaseDN = (Get-ADDomain).DistinguishedName
$CompanyDN = "OU=NetLab Company,$BaseDN"
$StaffDN = "OU=Staff,$CompanyDN"

$OldGroupsDN = "OU=Groups,$StaffDN"
$GroupsDN = "OU=Groups,$CompanyDN"

$OldGroups = Get-ADOrganizationalUnit `
    -Identity $OldGroupsDN -ErrorAction SilentlyContinue

$Groups = Get-ADOrganizationalUnit `
    -Identity $GroupsDN -ErrorAction SilentlyContinue

if ($OldGroups -and $Groups) {
    throw "Both old and new Groups OUs exist. Inspect them before proceeding."
}

if ($OldGroups) {
    Set-ADOrganizationalUnit -Identity $OldGroupsDN `
        -ProtectedFromAccidentalDeletion $false

    Move-ADObject -Identity $OldGroupsDN `
        -TargetPath $CompanyDN -Confirm:$false

    Set-ADOrganizationalUnit -Identity $GroupsDN `
        -ProtectedFromAccidentalDeletion $true

    Write-Host "Moved Groups beside Staff." -ForegroundColor Green
}
elseif (-not $Groups) {
    New-ADOrganizationalUnit -Name "Groups" `
        -Path $CompanyDN `
        -ProtectedFromAccidentalDeletion $true

    Write-Host "Created Groups OU." -ForegroundColor Green
}

# Create the two child OUs
foreach ($Name in @("Global Groups", "Domain Local Groups")) {

    $Path = "OU=$Name,$GroupsDN"

    if (-not (Get-ADOrganizationalUnit -Identity $Path `
        -ErrorAction SilentlyContinue)) {

        New-ADOrganizationalUnit -Name $Name `
            -Path $GroupsDN `
            -ProtectedFromAccidentalDeletion $true
    }
}

Write-Host "Group OU structure ready." -ForegroundColor Green

```

<img width="1801" height="881" alt="image" src="https://github.com/user-attachments/assets/85f35a38-9b08-4d37-b70a-c3151ec7825f" />



---



## Create all 16 security groups and memberships


In this download my script: https://github.com/Nin-Kanong/Network-System-Administration/blob/main/16.%20PowerShell%20Administration%20and%20Automation/04.%20Active%20Directory%20Automation/04.%20Create-Groups/Create-Groups.ps1



Then execute it:
```ps1
& "$env:USERPROFILE\Desktop\Create-Groups.ps1"
```


----------



## Create the two group OUs

```ps1
# ==========================================
# CREATE GLOBAL AND DOMAIN LOCAL GROUP OUs
# ==========================================

Import-Module ActiveDirectory -ErrorAction Stop

$BaseDN = (Get-ADDomain).DistinguishedName
$CompanyDN = "OU=NetLab Company,$BaseDN"
$GroupsDN = "OU=Groups,$CompanyDN"

# Verify existing Groups OU
$GroupsOU = Get-ADOrganizationalUnit `
    -Identity $GroupsDN `
    -ErrorAction Stop

# Create two child OUs
foreach ($Name in @("Global Groups", "Domain Local Groups")) {

    $Existing = @(
        Get-ADOrganizationalUnit `
            -Filter "Name -eq '$Name'" `
            -SearchBase $GroupsOU.DistinguishedName `
            -SearchScope OneLevel
    )

    if ($Existing.Count -eq 0) {

        New-ADOrganizationalUnit `
            -Name $Name `
            -Path $GroupsOU.DistinguishedName `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "Created: $Name" -ForegroundColor Green
    }
    else {
        Write-Host "Already exists: $Name" -ForegroundColor Yellow
    }
}

Write-Host "`nGroup containers are ready." -ForegroundColor Green
```

<img width="1115" height="881" alt="image" src="https://github.com/user-attachments/assets/46763282-252b-43e3-a373-025044594ddf" />



---


## Create all 16 groups and assign memberships


In this save script as:

```
Create-Groups.ps1
```


Then excute it:
```ps1
& "$env:USERPROFILE\Desktop\Create-Groups.ps1"
```

<img width="1911" height="856" alt="image" src="https://github.com/user-attachments/assets/bf917662-f756-4b56-8b2a-70a5eb659b97" />



<img width="1207" height="700" alt="image" src="https://github.com/user-attachments/assets/5ff49dd6-83f4-408c-bd93-4d529bfcda03" />





Then go to:

<img width="753" height="386" alt="image" src="https://github.com/user-attachments/assets/cf72ba36-62a9-486f-9454-24a45f3ffcb6" />


Now we got successful.

-----------
