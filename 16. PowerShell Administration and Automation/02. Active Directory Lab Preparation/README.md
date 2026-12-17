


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

| Department | Full Name         | Username            | Job Title |
| ---------- | ----------------- | ------------------- | --------- |
| HR         | Sergio Ramos      | `sergio.ramos`      | Manager   |
| HR         | Raphael Varane    | `raphael.varane`    | Employee  |
| HR         | Pepe              | `pepe`              | Employee  |
| IT         | Marcelo Vieira    | `marcelo.vieira`    | Manager   |
| IT         | Cristiano Ronaldo | `cristiano.ronaldo` | Employee  |
| IT         | Gareth Bale       | `gareth.bale`       | Employee  |
| Compliance | Keylor Navas      | `keylor.navas`      | Manager   |
| Compliance | Casemiro          | `casemiro`          | Employee  |
| Compliance | Karim Benzema     | `karim.benzema`     | Employee  |
| Finance    | Toni Kroos        | `toni.kroos`        | Manager   |
| Finance    | Luka Modric       | `luka.modric`       | Employee  |
| Finance    | Dani Carvajal     | `dani.carvajal`     | Employee  |
| Marketing  | Mesut Ozil        | `mesut.ozil`        | Manager   |
| Marketing  | Lucas Vazquez     | `lucas.vazquez`     | Employee  |
| Marketing  | Kylian Mbappe     | `kylian.mbappe`     | Employee  |
| Sales      | Zinedine Zidane   | `zinedine.zidane`   | Manager   |
| Sales      | Yan Diomande      | `yan.diomande`      | Employee  |
| Sales      | James Rodriguez   | `james.rodriguez`   | Employee  |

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
























































































