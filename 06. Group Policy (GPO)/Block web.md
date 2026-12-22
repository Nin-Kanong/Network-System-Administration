



---



## 





<img width="1901" height="882" alt="image" src="https://github.com/user-attachments/assets/4056a2b8-3737-414a-be11-de526fb36948" />



<img width="1906" height="887" alt="image" src="https://github.com/user-attachments/assets/c228ad7a-856b-46c2-ae57-6effb3dafc3e" />




<img width="702" height="581" alt="image" src="https://github.com/user-attachments/assets/0810bf38-bcd1-46a6-acd0-ea5aae78eb2d" />



| Rule Type | Controls What | Example | Best Used When |
|---|---|---|---|
| **Program** | A specific application (`.exe`) | Allow/block `chrome.exe` or `putty.exe` | You want to control a specific software regardless of port |
| **Port** | A specific TCP or UDP port | Allow port `80` (HTTP) or block `3389` (RDP) | You want to control traffic by port/service, not by app |
| **Predefined** | Built-in Windows services/roles | Active Directory Domain Services, File Sharing, Remote Desktop | You need standard Windows service ports configured automatically |
| **Custom** | Combination of program + port + protocol + IP scope + service | Allow `svchost.exe` on TCP `443` only to `10.0.0.5` | You need an advanced or combined rule |



<img width="705" height="577" alt="image" src="https://github.com/user-attachments/assets/fc5c7c17-1b0a-4eec-8525-b24265d79149" />



Configure Protocol and Ports:
| Setting | Value |
|---|---|
| Protocol type | TCP |
| Local port | All Ports |
| Remote port | Specific Ports |
| Remote ports | 80, 443 |



<img width="706" height="577" alt="image" src="https://github.com/user-attachments/assets/770f57f1-e412-49d6-a721-d72283483594" />
























