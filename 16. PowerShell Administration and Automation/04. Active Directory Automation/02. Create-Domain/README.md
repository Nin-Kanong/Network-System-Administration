<h1 align="center"> Create-Domain </h1>



----


## Objective

The objective of this lab is to create a new Active Directory domain using Windows PowerShell on Windows Server 2025.

The server DC01 will become the first Domain Controller (DC) of a new Active Directory forest named `netlab.com`.

This configuration provides centralized authentication, user management, computer management, DNS integration and Group Policy administration.


---

## Verify Server Readiness

Open Windows PowerShell as Administrator.

### Check Computer Name and Domain Membership

```ps1
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
```

<img width="990" height="136" alt="image" src="https://github.com/user-attachments/assets/8c3e1a03-0920-4996-96d1-4bb013c3b497" />



### Verify AD DS Installation


```powershell
Get-WindowsFeature AD-Domain-Services
```

<img width="942" height="137" alt="image" src="https://github.com/user-attachments/assets/38ea94e1-808a-4fd9-bc7d-a423fde2b485" />




---



## Create the Active Directory Domain

### Import the AD DS Deployment Module

```powershell
Import-Module ADDSDeployment
```

<img width="575" height="92" alt="image" src="https://github.com/user-attachments/assets/45a94eeb-e70b-406d-b1ce-5398c7cb313d" />



### Create the New Domain and Forest

Execute the following command:

```powershell
Install-ADDSForest -DomainName "netlab.com" -DomainNetbiosName "NETLAB" -InstallDNS
```

In this it require to input password, just input our password.



Then after completed it will restart auto:

<img width="1901" height="921" alt="image" src="https://github.com/user-attachments/assets/8171f92f-468a-45b8-bf5c-ab490d52e319" />


---

### Installation Process

During deployment:

1. PowerShell prompts you to enter a Directory Services Restore Mode (DSRM) password.
2. Enter and confirm a strong DSRM password.
3. Review the deployment information.
4. Confirm the installation by typing `Y`.
5. Windows Server configures Active Directory and DNS.
6. The server automatically restarts after successful promotion.

**Note:** The DSRM password is separate from the normal domain Administrator password. Store it securely. Do not save passwords in GitHub or plain-text scripts.




---


## Sign In to the New Domain

After the server restarts, sign in using the domain Administrator account.

Example:

```text
NETLAB\Administrator
```

Alternatively:

```text
Administrator@netlab.com
```

Use the password configured for the Administrator account during deployment.




<img width="1917" height="932" alt="image" src="https://github.com/user-attachments/assets/e0728c6e-65f9-4a3e-bb18-7f4e0e52b2bb" />





---

## Verify Domain Creation

Open PowerShell as Administrator.

### Verify Active Directory Domain

```powershell
Import-Module ActiveDirectory

Get-ADDomain | Select-Object DNSRoot, NetBIOSName, DomainMode
```

<img width="937" height="173" alt="image" src="https://github.com/user-attachments/assets/c7ed08e4-19f9-41c7-8683-8024529abe45" />





---

### Verify Forest

```powershell
Get-ADForest | Select-Object Name, RootDomain, ForestMode
```

<img width="747" height="127" alt="image" src="https://github.com/user-attachments/assets/84fafd69-8b53-44aa-b442-f21911b4f34b" />



---

### Verify Domain Controller

```powershell
Get-ADDomainController -Filter * | Select-Object HostName, IPv4Address, Site, IsGlobalCatalog
```

<img width="1106" height="132" alt="image" src="https://github.com/user-attachments/assets/6f2c1c09-7aa5-480c-adda-f36af1ed5bb7" />




---



### Verify Domain Services

```powershell
Get-Service NTDS, DNS, Netlogon, KDC
```

<img width="682" height="178" alt="image" src="https://github.com/user-attachments/assets/e3cafcf8-8074-411a-8f7a-a4a05043c1de" />


Verify that the services are running.

### Verify DNS

```powershell
Get-DnsServerZone

Resolve-DnsName netlab.com

Resolve-DnsName DC01.netlab.com

Resolve-DnsName -Name "_ldap._tcp.dc._msdcs.netlab.com" -Type SRV
```

<img width="1135" height="780" alt="image" src="https://github.com/user-attachments/assets/e5de4e67-4d17-479c-86c6-dff3aa9f4a9c" />



### Verify SYSVOL and NETLOGON

```powershell
Get-SmbShare | Where-Object Name -in @("SYSVOL", "NETLOGON")
```

<img width="805" height="158" alt="image" src="https://github.com/user-attachments/assets/1dab325c-50b3-4163-b65e-434d06c4fcd6" />


Both shares should be available after SYSVOL initialization.

### Run Domain Controller Diagnostics

```powershell
dcdiag /q
```

<img width="1896" height="258" alt="image" src="https://github.com/user-attachments/assets/8e5f6317-7631-4ae4-9e1e-1852ed6c7f71" />



Review the results and investigate any reported errors.


Now we see problem is:

- Issue 1 – KDC Event ID 7
- Issue 2 – Secure Boot DBX / SBAT
- Issue 3 – DFSREvent
- Issue 4 – SystemLog




### Fix and verify each issue

````ps1
Get-WinEvent -FilterHashtable @{
    LogName      = 'System'
    ProviderName = 'Microsoft-Windows-Kerberos-Key-Distribution-Center'
    Id           = 7
} -MaxEvents 10 |
    Format-List TimeCreated, Id, Message
````



### Issue 2: Secure Boot
First, check whether your Windows Server virtual machine uses UEFI.
```
Get-ComputerInfo |
    Select-Object BiosFirmwareType
```

Then:
```
Confirm-SecureBootUEFI
```


---


### Issue 3: DFS Replication

```ps1
$Since = (Get-Date).AddHours(-24)

Get-WinEvent -FilterHashtable @{
    LogName   = 'DFS Replication'
    StartTime = $Since
    Level     = 2, 3
} -ErrorAction SilentlyContinue |
    Select-Object TimeCreated,
                  Id,
                  ProviderName,
                  LevelDisplayName,
                  Message |
    Format-List
```




### Issue 4: SystemLog


```ps1
$Since = (Get-Date).AddMinutes(-60)

Get-WinEvent -FilterHashtable @{
    LogName   = 'System'
    StartTime = $Since
    Level     = 2, 3
} -ErrorAction SilentlyContinue |
    Select-Object TimeCreated,
                  Id,
                  ProviderName,
                  LevelDisplayName,
                  Message |
    Format-List
```



---


### Verify:
```ps1
# Verify AD DS
Get-Service NTDS, DNS, Netlogon, KDC, DFSR

# Verify SYSVOL and NETLOGON
Get-SmbShare -Name SYSVOL, NETLOGON

# Verify DFSR state
Get-CimInstance `
    -Namespace "root\MicrosoftDFS" `
    -ClassName DfsrReplicatedFolderInfo |
    Select-Object ReplicatedFolderName, State

# Verify domain controller
dcdiag /test:Advertising /test:SysVolCheck /test:NetLogons

# Verify DNS
dcdiag /test:DNS /DnsBasic
```




-----------



