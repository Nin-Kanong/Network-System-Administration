<h1 align="center"> Join Windows 11 to Domain – PowerShell </h1>


---


## **Target Network Configuration**

### **Domain Controller – DC01**

| **Configuration** | **DC01**                |
| ----------------- | ----------------------- |
| Operating System  | Windows Server 2025     |
| Hostname          | `DC01`                  |
| Domain            | `netlab.com`            |
| IPv4 Address      | `192.168.10.10`         |
| Subnet Mask       | `255.255.255.0`         |
| Preferred DNS     | `192.168.10.10`         |
| Default Gateway   | Blank                   |
| Network           | VMware VMnet2 Host-Only |

### **Domain Client – CLIENT01**

| **Configuration** | **CLIENT01**                            |
| ----------------- | --------------------------------------- |
| Operating System  | Windows 11 Pro / Education / Enterprise |
| Hostname          | `CLIENT01`                              |
| IPv4 Address      | `192.168.10.20`                         |
| Subnet Mask       | `255.255.255.0`                         |
| Preferred DNS     | `192.168.10.10`                         |
| Default Gateway   | Blank                                   |
| Domain            | `netlab.com`                            |
| Network           | VMware VMnet2 Host-Only                 |


---



## Check Windows 11 edition and hostname


Open PowerShell as Administrator:
### Check Windows edition
```ps1
Get-CimInstance Win32_OperatingSystem | Select-Object Caption, Version, BuildNumber
```
<img width="625" height="145" alt="image" src="https://github.com/user-attachments/assets/8327307a-2d10-44ff-89ae-462c2d868d34" />



### Check current hostname
```ps1
hostname
```



### Check network adapters
```ps1
Get-NetAdapter
```

<img width="1110" height="145" alt="image" src="https://github.com/user-attachments/assets/dfd2bc20-a59b-4fa6-b7a7-f2e1bc809af6" />




Now in this we got correct all.

-------


## Configure CLIENT01 IP and DNS

We will assign:
- IP: ``192.168.10.20``
- Subnet: ``/24``
- DNS: ``192.168.10.10``
- Gateway: ``None``


Then run:
```ps1
# ==========================================
# CLIENT01 - STATIC IP CONFIGURATION
# NETLAB COMPANY
# ==========================================

# Define configuration
$IfAlias = "Ethernet0"
$ClientIP = "192.168.10.20"
$PrefixLength = 24
$DNSServer = "192.168.10.10"

# Verify network adapter
Get-NetAdapter -Name $IfAlias -ErrorAction Stop

# Disable DHCP
Set-NetIPInterface `
    -InterfaceAlias $IfAlias `
    -AddressFamily IPv4 `
    -Dhcp Disabled

# Remove old IPv4 addresses except the intended address
Get-NetIPAddress `
    -InterfaceAlias $IfAlias `
    -AddressFamily IPv4 |
    Where-Object {
        $_.IPAddress -ne $ClientIP
    } |
    Remove-NetIPAddress -Confirm:$false

# Assign static IPv4 if not already configured
$ExistingIP = Get-NetIPAddress `
    -InterfaceAlias $IfAlias `
    -AddressFamily IPv4 |
    Where-Object IPAddress -eq $ClientIP

if (-not $ExistingIP) {
    New-NetIPAddress `
        -InterfaceAlias $IfAlias `
        -IPAddress $ClientIP `
        -PrefixLength $PrefixLength
}

# Configure DNS server
Set-DnsClientServerAddress `
    -InterfaceAlias $IfAlias `
    -ServerAddresses $DNSServer

# Verify
Get-NetIPConfiguration -InterfaceAlias $IfAlias
```


<img width="777" height="592" alt="image" src="https://github.com/user-attachments/assets/6c0f2e48-ec74-4379-be0c-f26167b3410b" />



Now we got successful.


---


## Test connection to Windows Server

Run these commands on CLIENT01:

```cmd
ping 192.168.10.10
```

<img width="612" height="270" alt="image" src="https://github.com/user-attachments/assets/ae416ed1-468d-4a78-9aa4-13177bc59e79" />



### Test DNS resolution
```ps1
Resolve-DnsName netlab.com
```


### Resolve domain controller
```ps1
Resolve-DnsName DC01.netlab.com
```


### Test LDAP connectivity
```ps1
Test-NetConnection DC01.netlab.com -Port 389
```




### Find domain controller
```ps1
nltest /dsgetdc:netlab.com
```

<img width="1336" height="882" alt="image" src="https://github.com/user-attachments/assets/e3e4df89-11c9-404b-ae46-7fe7bccb3aac" />



Successful.


-----




## Join CLIENT01 to netlab.com


Execute this on **Windows 11**:


### Get secure domain credentials
```ps1
$Credential = Get-Credential `
    -UserName "NETLAB\Administrator" `
    -Message "Enter NETLAB domain administrator password"
```

<img width="882" height="407" alt="image" src="https://github.com/user-attachments/assets/17eca753-72cf-451c-9d22-11d217ab188b" />


<img width="665" height="215" alt="image" src="https://github.com/user-attachments/assets/3bed7b05-0000-4004-9400-6d47246850c3" />



### Join Active Directory domain and restart
```ps1
Add-Computer `
    -DomainName "netlab.com" `
    -Server "DC01.netlab.com" `
    -Credential $Credential `
    -PassThru `
    -Verbose `
    -Restart
```

<img width="555" height="312" alt="image" src="https://github.com/user-attachments/assets/a7d1e07a-234c-4682-bf06-916350c38058" />


<img width="1536" height="802" alt="image" src="https://github.com/user-attachments/assets/ad185dfc-a71b-46aa-be21-0741e17ac915" />





Now it restarting.




------





## Verify domain joining
On CLIENT01, open PowerShell:

### Verify hostname and domain
```ps1
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
```

<img width="1028" height="257" alt="image" src="https://github.com/user-attachments/assets/ca6512dc-ebb6-46ee-8494-f2206c5bc774" />


Now we see our domain.


-----------
