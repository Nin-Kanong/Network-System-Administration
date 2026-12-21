<h1 align="center"> Install Active Directory Domain Services (AD DS) </h1>


---


## Check server readiness
Open PowerShell as Administrator.

### Check hostname
```ps1
hostname
```

### Check network configuration
```ps1
Get-NetIPConfiguration
```

### Check domain membership
```ps1
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
```

<img width="1301" height="366" alt="image" src="https://github.com/user-attachments/assets/abbb4d1d-9632-4c5c-8993-e5e5eb91dc5b" />



So in this, I don't have any domain yet.



----


## Install AD DS


```ps1
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
```

<img width="1917" height="360" alt="image" src="https://github.com/user-attachments/assets/65454eac-2275-4d38-b296-8bf329410e2b" />



Now it starting install, just wait it until it complete.



<img width="850" height="181" alt="image" src="https://github.com/user-attachments/assets/3fd7e527-d4c8-4d38-a5fc-3b947cf0da68" />



Now it completed to install.



Then verify it:
```ps1
Get-WindowsFeature AD-Domain-Services
```
<img width="932" height="172" alt="image" src="https://github.com/user-attachments/assets/9daa454a-4a1d-43d8-bd69-12419d05c4b7" />



----









































