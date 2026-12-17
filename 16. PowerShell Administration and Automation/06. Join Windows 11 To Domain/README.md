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
Get-ComputerInfo | Select-Object WindowsProductName, WindowsEditionId
```


### Check current hostname
```ps1
hostname
```



### Check network adapters
```ps1
Get-NetAdapter
```




-------


## Configure CLIENT01 IP and DNS

































