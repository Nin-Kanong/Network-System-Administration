


---


## NETLAB network topology

<img width="934" height="758" alt="image" src="https://github.com/user-attachments/assets/2dcee63d-f6e6-49de-a522-dfe1a8b314ba" />


---

### **Network Addressing Table**

| **Configuration** | **DC01**                | **CLIENT01**            |
| ----------------- | ----------------------- | ----------------------- |
| Operating System  | Windows Server 2025     | Windows 11 Pro          |
| Hostname          | `DC01`                  | `CLIENT01`              |
| IPv4 Address      | `192.168.10.10`         | `192.168.10.11`         |
| Subnet Mask       | `255.255.255.0`         | `255.255.255.0`         |
| Preferred DNS     | `192.168.10.10`         | `192.168.10.10`         |
| Default Gateway   | Blank                   | Blank                   |
| Domain            | `netlab.com`            | `netlab.com`            |
| FQDN              | `dc01.netlab.com`       | `client01.netlab.com`   |
| Role              | Domain Controller       | Domain Member           |
| Network           | VMware VMnet2 Host-Only | VMware VMnet2 Host-Only |

**Network ID:** `192.168.10.0/24`\
**DNS Server:** `192.168.10.10`\
**Domain Name:** `netlab.com`


---



## Active Directory company structure

<img width="3092" height="804" alt="image" src="https://github.com/user-attachments/assets/2aa2bfa9-3ccd-400b-9f36-32b51ee4c8b7" />


### Active Directory OU hierarchy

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
    ├── Groups
    │   └── Security Groups
    │
    ├── Workstations
    │   └── CLIENT01
    │
    └── Servers
        └── Future Member Servers
```

----


## Company departments and management hierarchy


<img width="9462" height="964" alt="image" src="https://github.com/user-attachments/assets/e8cd0e59-3c1d-4dba-a151-39675e68321e" />



### **Department account summary**

| Department | Manager         | Employees                      | Total  |
| ---------- | --------------- | ------------------------------ | ------ |
| HR         | Sergio Ramos    | Raphael Varane, Pepe           | 3      |
| IT         | Marcelo Vieira  | Cristiano Ronaldo, Gareth Bale | 3      |
| Compliance | Keylor Navas    | Casemiro, Karim Benzema        | 3      |
| Finance    | Toni Kroos      | Luka Modric, Dani Carvajal     | 3      |
| Marketing  | Mesut Ozil      | Lucas Vazquez, Kylian Mbappe   | 3      |
| Sales      | Zinedine Zidane | Yan Diomande, James Rodriguez  | 3      |
| **Total**  | **6 Managers**  | **12 Employees**               | **18** |

### **Active Directory OU structure**

```
netlab.com
└── NETLAB COMPANY
    └── Staff
        ├── HR
        │   ├── Sergio Ramos
        │   ├── Raphael Varane
        │   └── Pepe
        ├── IT
        │   ├── Marcelo Vieira
        │   ├── Cristiano Ronaldo
        │   └── Gareth Bale
        ├── Compliance
        │   ├── Keylor Navas
        │   ├── Casemiro
        │   └── Karim Benzema
        ├── Finance
        │   ├── Toni Kroos
        │   ├── Luka Modric
        │   └── Dani Carvajal
        ├── Marketing
        │   ├── Mesut Ozil
        │   ├── Lucas Vazquez
        │   └── Kylian Mbappe
        └── Sales
            ├── Zinedine Zidane
            ├── Yan Diomande
            └── James Rodriguez
```


---



## User Account Naming Convention

<img width="9522" height="1036" alt="image" src="https://github.com/user-attachments/assets/1f4914ec-cf3e-498d-8234-d7223e2fa417" />


### **Complete account summary**


| Department | Full Name         | Username            | Job Title | Initial Password |
| ---------- | ----------------- | ------------------- | --------- | ---------------- |
| HR         | Sergio Ramos      | `sergio.ramos`      | Manager   | `@R44m00s!`      |
| HR         | Raphael Varane    | `raphael.varane`    | Employee  | `@V4r4n3!`       |
| HR         | Pepe              | `pepe`              | Employee  | `@p33p33`        |
| IT         | Marcelo Vieira    | `marcelo.vieira`    | Manager   | `@M4rc310`       |
| IT         | Cristiano Ronaldo | `cristiano.ronaldo` | Employee  | `@R0n41d0`       |
| IT         | Gareth Bale       | `gareth.bale`       | Employee  | `@B44l33!`       |
| Compliance | Keylor Navas      | `keylor.navas`      | Manager   | `@N44v44s!`      |
| Compliance | Casemiro          | `casemiro`          | Employee  | `@C4s3m1r0!`     |
| Compliance | Karim Benzema     | `karim.benzema`     | Employee  | `@B3nz3m4!`      |
| Finance    | Toni Kroos        | `toni.kroos`        | Manager   | `@Kr00s!`        |
| Finance    | Luka Modric       | `luka.modric`       | Employee  | `@M0dr1c!`       |
| Finance    | Dani Carvajal     | `dani.carvajal`     | Employee  | `@C4rv4j4l!`     |
| Marketing  | Mesut Ozil        | `mesut.ozil`        | Manager   | `@M3sut0z1l`     |
| Marketing  | Lucas Vazquez     | `lucas.vazquez`     | Employee  | `@V4zqu3z`       |
| Marketing  | Kylian Mbappe     | `kylian.mbappe`     | Employee  | `@Mb4pp3`        |
| Sales      | Zinedine Zidane   | `zinedine.zidane`   | Manager   | `@Z1d4n3`        |
| Sales      | Yan Diomande      | `yan.diomande`      | Employee  | `@D10m4nd3`      |
| Sales      | James Rodriguez   | `james.rodriguez`   | Employee  | `@R0dr1gu3z`     |



---

### **Account configuration standards**

| Active Directory attribute | Configuration                   |
| -------------------------- | ------------------------------- |
| `Name`                     | Full name                       |
| `sAMAccountName`           | `firstname.lastname`            |
| `UserPrincipalName`        | `firstname.lastname@netlab.com` |
| `DisplayName`              | Full name                       |
| `Department`               | HR, IT, Finance, etc.           |
| `Title`                    | Department Manager / Employee   |
| `Company`                  | NETLAB COMPANY                  |



---



## Global and Domain Local Security Groups

### Global Security Groups - Domain Local Security Groups


<img width="1236" height="2024" alt="image" src="https://github.com/user-attachments/assets/dee57118-0749-4f02-99ec-1d6bf541b17f" />



### **Global Security Groups**

| Group Name      | Members                        | Scope  | Type     |
| --------------- | ------------------------------ | ------ | -------- |
| `GG_HR`         | Raphael Varane, Pepe           | Global | Security |
| `GG_IT`         | Cristiano Ronaldo, Gareth Bale | Global | Security |
| `GG_Finance`    | Luka Modric, Dani Carvajal     | Global | Security |
| `GG_Compliance` | Casemiro, Karim Benzema        | Global | Security |
| `GG_Marketing`  | Lucas Vazquez, Kylian Mbappe   | Global | Security |
| `GG_Sales`      | Yan Diomande, James Rodriguez  | Global | Security |
| `GG_General`    | All 12 employees               | Global | Security |
| `GG_Management` | All 6 managers                 | Global | Security |

### **Domain Local Security Groups**

| Group Name             | Members (Nested Global Group) | Scope        | Type     |
| ---------------------- | ----------------------------- | ------------ | -------- |
| `DL_HR_Modify`         | `GG_HR`                       | Domain Local | Security |
| `DL_IT_Modify`         | `GG_IT`                       | Domain Local | Security |
| `DL_Finance_Modify`    | `GG_Finance`                  | Domain Local | Security |
| `DL_Compliance_Modify` | `GG_Compliance`               | Domain Local | Security |
| `DL_Marketing_Modify`  | `GG_Marketing`                | Domain Local | Security |
| `DL_Sales_Modify`      | `GG_Sales`                    | Domain Local | Security |
| `DL_General_Modify`    | `GG_General`                  | Domain Local | Security |
| `DL_Management_Modify` | `GG_Management`               | Domain Local | Security |




--------

