

---



### Active Directory Security Group Structure

```
netlab.com
│
└── NETLAB COMPANY
    │
    ├── Staff
    │   ├── Compliance
    │   ├── Finance
    │   ├── HR
    │   ├── IT
    │   ├── Marketing
    │   └── Sales
    │
    └── Groups
        ├── Global Groups
        └── Domain Local Groups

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


In this download my script:






































