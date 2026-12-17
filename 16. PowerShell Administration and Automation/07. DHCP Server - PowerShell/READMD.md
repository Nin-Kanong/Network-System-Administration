


---



## Disable VMware's DHCP service

1. Open VMware Workstation.
2. Select **Edit** → **Virtual Network Editor**.
3. Select **VMnet2**.
4. Confirm the network is **Host-only**.
5. Uncheck **Use local DHCP service to distribute IP addresses to VMs**.
6. Click **Apply** and **OK**.


<img width="687" height="649" alt="image" src="https://github.com/user-attachments/assets/f4de7b6e-96c0-4a33-aaaa-6fc8e71ff581" />


> **Note**: In this we need to **Power Off** our machine, then disable **DHCP**.



---


## Install DHCP Server role on DC01

Then open **Power On** it again.


Then open **PowerShell**, then run:
```ps1
# Check DHCP Server role
Get-WindowsFeature -Name DHCP

# Install DHCP Server if missing
$DHCPFeature = Get-WindowsFeature -Name DHCP

if ($DHCPFeature.InstallState -ne "Installed") {

    Install-WindowsFeature `
        -Name DHCP `
        -IncludeManagementTools `
        -ErrorAction Stop

    Write-Host "DHCP Server installed successfully." `
        -ForegroundColor Green
}
else {
    Write-Host "DHCP Server is already installed." `
        -ForegroundColor Yellow
}

# Load DHCP module
Import-Module DhcpServer -ErrorAction Stop

# Start DHCP service
Set-Service DHCPServer -StartupType Automatic
Start-Service DHCPServer

# Verify
Get-Service DHCPServer
```

<img width="1917" height="756" alt="image" src="https://github.com/user-attachments/assets/0dd69609-6967-4f5c-bbfb-544f59301789" />





Now it starting install.



<img width="1471" height="888" alt="image" src="https://github.com/user-attachments/assets/b69acd57-e9fe-4e90-8730-7af09c2f2cd0" />




Now we got successful.


----




## Authorize DHCP Server in Active Directory

Because DC01 is a Domain Controller, DHCP must be authorized in Active Directory.


First, create the DHCP security groups and restart the service:


**Create DHCP security groups**:
```ps1
netsh dhcp add securitygroups
```


**Restart DHCP service**:
```ps1
Restart-Service DHCPServer
```

<img width="903" height="300" alt="image" src="https://github.com/user-attachments/assets/7f87feaf-de94-4981-9135-f6d4d2b9181d" />




Now authorize DC01:
```ps1
$ServerName = "DC01.netlab.com"
$ServerIP = "192.168.10.10"

# Check existing authorization
$Authorized = Get-DhcpServerInDC |
    Where-Object {
        $_.IPAddress.ToString() -eq $ServerIP
    }

if (-not $Authorized) {

    Add-DhcpServerInDC `
        -DnsName $ServerName `
        -IPAddress $ServerIP `
        -ErrorAction Stop

    Write-Host "DHCP server authorized." -ForegroundColor Green
}
else {
    Write-Host "DHCP server already authorized." `
        -ForegroundColor Yellow
}

# Verify authorization
Get-DhcpServerInDC
```

<img width="1846" height="741" alt="image" src="https://github.com/user-attachments/assets/401a6fd8-2ecb-4192-be79-f07d1dd02ccc" />








-----


### Create the DHCP IPv4 scope

Now create our DHCP scope.

Run:
```ps1
# DHCP scope configuration
$ScopeID = "192.168.10.0"

# Check existing scope
$ExistingScope = Get-DhcpServerv4Scope |
    Where-Object {
        $_.ScopeId.ToString() -eq $ScopeID
    }

if (-not $ExistingScope) {

    Add-DhcpServerv4Scope `
        -Name "NETLAB-LAN" `
        -StartRange "192.168.10.100" `
        -EndRange "192.168.10.200" `
        -SubnetMask "255.255.255.0" `
        -State Active `
        -ErrorAction Stop

    Write-Host "DHCP scope created successfully." `
        -ForegroundColor Green
}
else {
    Write-Host "DHCP scope already exists. Review its range before proceeding." `
        -ForegroundColor Yellow
}

# Verify scope
Get-DhcpServerv4Scope |
    Format-Table ScopeId, Name, StartRange,
                 EndRange, State -AutoSize
```

<img width="1882" height="802" alt="image" src="https://github.com/user-attachments/assets/f62317d1-5e00-4dbe-8c07-2089c47d7b49" />


-----




## Configure DHCP Scope Options



Now tell DHCP which DNS server and domain suffix to provide to clients.
```ps1
Set-DhcpServerv4OptionValue `
    -ScopeId "192.168.10.0" `
    -DnsServer "192.168.10.10" `
    -DnsDomain "netlab.com"
```



Verify:
```ps1'
Get-DhcpServerv4OptionValue `
    -ScopeId "192.168.10.0"
```

<img width="1033" height="272" alt="image" src="https://github.com/user-attachments/assets/4e89e9b6-b6d3-4db2-acf8-3190dd795d00" />






Now we got successful.


----
