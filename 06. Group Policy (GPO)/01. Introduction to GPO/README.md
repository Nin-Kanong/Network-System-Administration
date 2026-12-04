<h1 align="center"> Introduction to Group Policy Object (GPO) </h1>


---


## **What is Group Policy?**

**Group Policy** is a Microsoft Windows feature that allows administrators to centrally manage operating system settings, user configurations, computer configurations, and security policies within an Active Directory environment.

A **Group Policy Object (GPO)** is a collection of policy settings that administrators configure and apply to users and computers within a domain.

Instead of configuring each computer individually, administrators can use GPOs to enforce consistent configurations across an organization.

## **Group Policy Architecture**


<img width="1024" height="550" alt="download" src="https://github.com/user-attachments/assets/09be264b-fd6b-4e82-94b7-3527c913b3e5" />


Centralized policy management and enforcement through Active Directory.

## **Main Functions of GPO**

| Function                      | Description                                                  |
| ----------------------------- | ------------------------------------------------------------ |
| **Centralized Management**    | Manages user and computer settings across the domain.        |
| **Password Policy**           | Configures password length, complexity, and expiration.      |
| **Account Lockout Policy**    | Restricts accounts after repeated failed login attempts.     |
| **Desktop Management**        | Configures wallpapers, Start menus, and desktop settings.    |
| **Software Deployment**       | Deploys supported software packages to domain computers.     |
| **Access Control**            | Restricts access to system features and resources.           |
| **Windows Update Management** | Controls Windows update behavior and installation schedules. |
| **Device Restrictions**       | Restricts removable storage and other devices.               |
| **Firewall Management**       | Centrally configures Windows Firewall rules.                 |
| **Security Auditing**         | Configures security event logging and audit policies.        |
| **Script Deployment**         | Executes startup, shutdown, logon, and logoff scripts.       |
| **Resource Mapping**          | Automatically maps network drives and printers.              |

## **Types of Group Policy**

| Type                          | Description                                                    |
| ----------------------------- | -------------------------------------------------------------- |
| **Local Group Policy (LGPO)** | Applies settings to an individual Windows computer.            |
| **Domain Group Policy**       | Centrally manages users and computers within Active Directory. |


````mermaid
flowchart TD
    A["Group Policy"]

    A --> B["Local Group Policy"]
    A --> C["Domain Group Policy"]

    B --> D["Individual Computer"]

    C --> E["Site"]
    C --> F["Domain"]
    C --> G["Organizational Unit"]

    classDef normal fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef local fill:#172554,stroke:#3b82f6,color:#93c5fd
    classDef domain fill:#052e16,stroke:#22c55e,color:#86efac

    class A normal
    class B,D local
    class C,E,F,G domain
````



## **Group Policy Configuration Structure**

Every GPO contains two main configuration sections.

| Configuration              | Description                                                                                                                           |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| **Computer Configuration** | Applies settings to computers regardless of which user signs in.                                                                      |
| **User Configuration**     | Applies settings to users regardless of which eligible domain computer they sign in to, subject to policy scope and processing rules. |

```
Group Policy Object (GPO)
│
├── Computer Configuration
│   ├── Policies
│   │   ├── Software Settings
│   │   ├── Windows Settings
│   │   └── Administrative Templates
│   │
│   └── Preferences
│       ├── Windows Settings
│       └── Control Panel Settings
│
└── User Configuration
    ├── Policies
    │   ├── Software Settings
    │   ├── Windows Settings
    │   └── Administrative Templates
    │
    └── Preferences
        ├── Windows Settings
        └── Control Panel Settings
```

### **Computer Configuration vs. User Configuration**

| Feature                | Computer Configuration | User Configuration |
| ---------------------- | ---------------------- | ------------------ |
| **Target**             | Computer accounts      | User accounts      |
| **Initial Processing** | Computer startup       | User logon         |
| **Firewall Settings**  | Yes                    | Generally no       |
| **Windows Update**     | Yes                    | Generally no       |
| **Desktop Wallpaper**  | Generally no           | Yes                |
| **Drive Mapping**      | Generally no           | Yes                |
| **Startup Scripts**    | Yes                    | No                 |
| **Logon Scripts**      | No                     | Yes                |

## **Group Policy Components**

A domain GPO consists of two main storage components.

| Component | Full Name                       | Purpose                                                                       |
| --------- | ------------------------------- | ----------------------------------------------------------------------------- |
| **GPC**   | Group Policy Container          | Stores GPO metadata in Active Directory.                                      |
| **GPT**   | Group Policy Template           | Stores file-based policy settings, scripts, and configuration data in SYSVOL. |
| **GUID**  | Globally Unique Identifier      | Uniquely identifies each GPO.                                                 |
| **GPMC**  | Group Policy Management Console | Creates, manages, links, and monitors GPOs.                                   |
| **CSE**   | Client-Side Extension           | Processes specific policy settings on client computers.                       |


````mermaid
flowchart TD
    A["Group Policy Object"]

    A --> B["Group Policy Container - GPC"]
    A --> C["Group Policy Template - GPT"]

    B --> D["Active Directory Database"]
    C --> E["SYSVOL"]

    D --> F["GPO Metadata"]
    E --> G["Policy Settings and Scripts"]

    classDef normal fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef ad fill:#172554,stroke:#3b82f6,color:#93c5fd
    classDef sysvol fill:#052e16,stroke:#22c55e,color:#86efac

    class A normal
    class B,D,F ad
    class C,E,G sysvol
````



**GPC Location:**

```
CN=Policies,CN=System,DC=netlab,DC=com
```

**GPT Location:**

```
\\netlab.com\SYSVOL\netlab.com\Policies
```


## **Group Policy Processing Order (LSDOU)**

Group Policies are normally processed in the following order:

| Order | Letter | Policy Level                     |
| ----- | ------ | -------------------------------- |
| 1     | **L**  | Local Group Policy               |
| 2     | **S**  | Site Group Policy                |
| 3     | **D**  | Domain Group Policy              |
| 4     | **OU** | Organizational Unit Group Policy |


<img width="1024" height="550" alt="download" src="https://github.com/user-attachments/assets/b3d448bf-ee15-4738-85fe-7fe4a0d45d81" />



### **Flow Diagram**
````mermaidflowchart TD
    L["L - Local Group Policy"]
    S["S - Site Group Policy"]
    D["D - Domain Group Policy"]
    OU["OU - Organizational Unit Policy"]
    R["Resultant Policy"]

    L --> S --> D --> OU --> R

    classDef local fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef site fill:#172554,stroke:#3b82f6,color:#93c5fd
    classDef domain fill:#3b0764,stroke:#a855f7,color:#d8b4fe
    classDef ou fill:#422006,stroke:#eab308,color:#fef08a
    classDef result fill:#052e16,stroke:#22c55e,color:#86efac

    class L local
    class S site
    class D domain
    class OU ou
    class R result
````


## **Group Policy Inheritance and Filtering**

| Feature                 | Description                                                                                        |
| ----------------------- | -------------------------------------------------------------------------------------------------- |
| **GPO Link**            | Associates a GPO with a site, domain, or OU.                                                       |
| **Inheritance**         | Allows policies to apply to child organizational units.                                            |
| **Block Inheritance**   | Prevents non-enforced inherited GPO links from applying.                                           |
| **Enforced**            | Prevents lower-level policies from overriding conflicting settings and bypasses Block Inheritance. |
| **Link Order**          | Determines precedence among GPO links at the same location.                                        |
| **Security Filtering**  | Restricts GPO application to eligible users, computers, or security groups.                        |
| **WMI Filtering**       | Applies GPOs according to conditions such as operating system or hardware properties.              |
| **Loopback Processing** | Determines user policy settings based on the computer's location and applicable GPOs.              |
| **Link Enabled**        | Controls whether a particular GPO link is active.                                                  |
| **GPO Status**          | Enables or disables the user or computer configuration sections.                                   |


### **Example GPO Inheritance Structure**

````mermaid
flowchart TD
    D["Domain: netlab.com"]
    P["Domain Security Policy"]

    P -.->|Linked| D

    D --> IT["OU: IT"]
    D --> HR["OU: HR"]
    D --> FIN["OU: Finance"]

    ITG["IT Policy"] -.->|Linked| IT
    HRG["HR Policy"] -.->|Linked| HR
    FING["Finance Policy"] -.->|Linked| FIN

    IT --> ITU["IT Users and Computers"]
    HR --> HRU["HR Users and Computers"]
    FIN --> FINU["Finance Users and Computers"]

    classDef domain fill:#172554,stroke:#3b82f6,color:#93c5fd
    classDef policy fill:#422006,stroke:#eab308,color:#fef08a
    classDef ou fill:#3b0764,stroke:#a855f7,color:#d8b4fe
    classDef object fill:#052e16,stroke:#22c55e,color:#86efac

    class D domain
    class P,ITG,HRG,FING policy
    class IT,HR,FIN ou
    class ITU,HRU,FINU object
````



## **Default Group Policy Objects**

Active Directory creates two default GPOs when a new domain is established.

| Default GPO                           | Linked Location       | Purpose                                                                                   |
| ------------------------------------- | --------------------- | ----------------------------------------------------------------------------------------- |
| **Default Domain Policy**             | Domain root           | Domain-wide account policies, including password, account lockout, and Kerberos policies. |
| **Default Domain Controllers Policy** | Domain Controllers OU | Security configurations and user rights for domain controllers.                           |

It is recommended to create separate custom GPOs for additional configurations rather than placing all settings inside the default policies.

> **Important:** To configure different password and account lockout policies for selected domain users or global security groups, use Fine-Grained Password Policies (FGPP), rather than ordinary OU-linked GPOs.


## **Group Policy Settings States**

| State              | Description                                    |
| ------------------ | ---------------------------------------------- |
| **Not Configured** | The GPO does not define the setting.           |
| **Enabled**        | Activates the behavior defined by the setting. |
| **Disabled**       | Disables the behavior defined by the setting.  |

The actual effect of Enabled or Disabled depends on the individual policy's description.

## **Group Policy vs. Group Policy Preferences**

| Feature               | Group Policy                                | Group Policy Preferences                          |
| --------------------- | ------------------------------------------- | ------------------------------------------------- |
| **Purpose**           | Enforce administrative settings             | Configure preferred settings                      |
| **User Modification** | Often restricted                            | Often permitted                                   |
| **Configuration**     | Security and system policies                | Resource and environment settings                 |
| **Examples**          | Password policy, firewall, USB restrictions | Drive maps, printers, shortcuts                   |
| **Refresh**           | Reapplies according to processing rules     | Can restore configured preferences during refresh |

## **How Group Policy Works**

````mermaid
flowchart TD
    A["System Administrator"]
    B["Create and Configure GPO"]
    C["Link GPO to Domain or OU"]
    D["Store GPO in AD and SYSVOL"]
    E["CLIENT01 Starts or User Logs In"]
    F["Discover Domain Controller"]
    G["Retrieve Applicable GPOs"]
    H{"Scope and Filtering Match?"}
    I["Process Policy Settings"]
    J["Policy Applied"]
    K["GPO Not Applied"]

    A --> B --> C --> D
    D --> E --> F --> G --> H
    H -->|Yes| I --> J
    H -->|No| K

    classDef normal fill:#172554,stroke:#3b82f6,color:#93c5fd
    classDef service fill:#3b0764,stroke:#a855f7,color:#d8b4fe
    classDef decision fill:#422006,stroke:#eab308,color:#fef08a
    classDef success fill:#052e16,stroke:#22c55e,color:#86efac
    classDef danger fill:#450a0a,stroke:#ef4444,color:#fca5a5

    class A,E normal
    class B,C,D,F,G service
    class H decision
    class I,J success
    class K danger
````


---


## **Group Policy Refresh Interval**

| Device or Event             | Default Processing Time                                        |
| --------------------------- | -------------------------------------------------------------- |
| **Domain Member Computers** | Every 90 minutes, with a randomized delay of up to 30 minutes. |
| **Domain Controllers**      | Every 5 minutes for computer policies.                         |
| **Computer Startup**        | During startup policy processing.                              |
| **User Logon**              | During logon policy processing.                                |
| **Manual Refresh**          | Triggered using `gpupdate`.                                    |

Some settings require a restart or user sign-out and sign-in before they take effect.&#x20;

---


## **Group Policy Administration Tools**

| Tool                                 | Command          | Purpose                            |
| ------------------------------------ | ---------------- | ---------------------------------- |
| Group Policy Management Console      | `gpmc.msc`       | Manage domain GPOs.                |
| Local Group Policy Editor            | `gpedit.msc`     | Configure local Group Policy.      |
| Local Security Policy                | `secpol.msc`     | Manage local security settings.    |
| Resultant Set of Policy              | `rsop.msc`       | View resultant policy information. |
| Active Directory Users and Computers | `dsa.msc`        | Manage users, computers, and OUs.  |
| Event Viewer                         | `eventvwr.msc`   | Monitor Group Policy events.       |
| PowerShell                           | `powershell.exe` | Automate GPO administration.       |

## **Important Group Policy Commands**

### **Command Prompt**

| Command                            | Purpose                                    |
| ---------------------------------- | ------------------------------------------ |
| `gpupdate`                         | Refreshes Group Policy.                    |
| `gpupdate /force`                  | Reapplies all applicable policy settings.  |
| `gpupdate /target:computer /force` | Refreshes computer policies.               |
| `gpupdate /target:user /force`     | Refreshes user policies.                   |
| `gpresult /r`                      | Displays applied Group Policy information. |
| `gpresult /v`                      | Displays detailed policy information.      |
| `gpresult /scope computer /r`      | Displays computer policy results.          |
| `gpresult /scope user /r`          | Displays user policy results.              |
| `gpresult /h C:\GPOReport.html /f` | Generates an HTML Group Policy report.     |

### **PowerShell**

| Command                      | Purpose                                        |
| ---------------------------- | ---------------------------------------------- |
| `Get-GPO -All`               | Lists all domain GPOs.                         |
| `New-GPO`                    | Creates a new GPO.                             |
| `New-GPLink`                 | Links a GPO to an AD container.                |
| `Set-GPLink`                 | Modifies a GPO link.                           |
| `Get-GPInheritance`          | Displays Group Policy inheritance information. |
| `Get-GPOReport`              | Generates GPO configuration reports.           |
| `Get-GPResultantSetOfPolicy` | Generates resultant policy information.        |
| `Backup-GPO`                 | Backs up GPO configurations.                   |
| `Restore-GPO`                | Restores a backed-up GPO.                      |
| `Import-GPO`                 | Imports backed-up policy settings.             |
| `Remove-GPO`                 | Deletes a GPO.                                 |
| `Invoke-GPUpdate`            | Triggers a Group Policy refresh.               |

The PowerShell commands require the GroupPolicy module and appropriate administrative permissions.

## **Common Group Policy Configurations**

| Category                  | Configuration Examples                                         |
| ------------------------- | -------------------------------------------------------------- |
| **Account Security**      | Password complexity, minimum password length, account lockout. |
| **Desktop Management**    | Desktop wallpaper, screen saver, Start menu restrictions.      |
| **Device Security**       | Block USB storage and unauthorized devices.                    |
| **System Restrictions**   | Restrict Control Panel, CMD, and Registry Editor.              |
| **Network Security**      | Windows Firewall and network access settings.                  |
| **File Services**         | Network drive mapping and shared folder access.                |
| **Print Services**        | Deploy shared printers.                                        |
| **Windows Update**        | Automatic updates, installation schedules, and deadlines.      |
| **Application Control**   | AppLocker and supported application restrictions.              |
| **Endpoint Security**     | Microsoft Defender Antivirus configurations.                   |
| **Security Auditing**     | Logon events, account management, and object access.           |
| **Remote Administration** | Remote Desktop and remote management settings.                 |
| **Power Management**      | Sleep, shutdown, and power configurations.                     |


## **Group Policy Security Threats**

| Threat                          | Description                                              | Countermeasure                             |
| ------------------------------- | -------------------------------------------------------- | ------------------------------------------ |
| **GPO Abuse**                   | Unauthorized modification of Group Policy.               | Restrict GPO editing permissions.          |
| **Privilege Escalation**        | Exploits insecure GPO permissions.                       | Audit delegation and ACLs.                 |
| **Malicious Script Deployment** | Uses compromised GPOs to distribute malicious scripts.   | Monitor SYSVOL and GPO changes.            |
| **Security Policy Tampering**   | Disables security controls through GPOs.                 | Audit policy modifications.                |
| **Credential Exposure**         | Sensitive credentials stored in policy files or scripts. | Never store plaintext credentials in GPOs. |
| **Excessive Permissions**       | Grants unnecessary administrative privileges.            | Apply the Principle of Least Privilege.    |
| **GPO Misconfiguration**        | Incorrect policies disrupt systems or weaken security.   | Test configurations in a dedicated OU.     |





----
