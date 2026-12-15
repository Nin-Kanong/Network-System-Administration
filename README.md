<h1 align="center"> Network & System Administration </h1>

<img width="1024" height="550" alt="image" src="https://github.com/user-attachments/assets/531da45c-f365-4909-ade6-f6db0d1e8f6f" />


---

`Windows Server 2025` · `Active Directory` · `Network Services` · `Infrastructure Security`

A hands-on enterprise infrastructure lab focused on deploying, managing, securing, and troubleshooting Windows Server environments using practical, real-world administration scenarios.

## **Infrastructure Architecture**

````mermaid
flowchart TB
    HOST["💻 Host Machine | Windows 11"]

    subgraph VM["VMware Workstation | VMnet2 Host-Only"]
        direction TB

        NET["🌐 Internal Network | 192.168.10.0/24"]

        subgraph DC["🖥️ DC01 | Windows Server 2025 | 192.168.10.10"]
            direction TB

            AD["Active Directory<br/>netlab.com"]
            DNS["DNS Server<br/>Name Resolution"]
            DHCP["DHCP Server<br/>IP Allocation"]
            GPO["Group Policy<br/>Centralized Management"]
            FILE["File & Print Services<br/>SMB | NTFS"]
            WSUS["WSUS<br/>Patch Management"]
            BACKUP["Windows Server Backup<br/>Disaster Recovery"]
        end

        subgraph PC["💻 CLIENT01 | Windows 11"]
            direction TB

            AUTH["Domain Authentication"]
            POLICY["Security Policies"]
            RESOURCE["Network Resources"]
            UPDATE["Windows Updates"]
        end

        NET --- DC
        NET --- PC

        AD --> AUTH
        DNS --> AUTH
        DHCP --> PC
        GPO --> POLICY
        FILE --> RESOURCE
        WSUS --> UPDATE
    end

    HOST --> NET

    classDef host fill:#1e293b,stroke:#94a3b8,color:#f8fafc,stroke-width:2px
    classDef network fill:#164e63,stroke:#22d3ee,color:#cffafe,stroke-width:2px
    classDef identity fill:#172554,stroke:#60a5fa,color:#dbeafe,stroke-width:2px
    classDef service fill:#312e81,stroke:#818cf8,color:#e0e7ff,stroke-width:2px
    classDef security fill:#4c1d95,stroke:#a78bfa,color:#ede9fe,stroke-width:2px
    classDef recovery fill:#713f12,stroke:#facc15,color:#fef3c7,stroke-width:2px
    classDef client fill:#064e3b,stroke:#34d399,color:#d1fae5,stroke-width:2px

    class HOST host
    class NET network
    class AD identity
    class DNS,DHCP,FILE service
    class GPO,WSUS security
    class BACKUP recovery
    class AUTH,POLICY,RESOURCE,UPDATE client

    style VM fill:transparent,stroke:#64748b,stroke-width:2px
    style DC fill:transparent,stroke:#3b82f6,stroke-width:2px
    style PC fill:transparent,stroke:#10b981,stroke-width:2px

    linkStyle default stroke:#94a3b8,stroke-width:1.8px
````

## **Lab Environment**

| Component         | Configuration       |
| ----------------- | ------------------- |
| Virtualization    | VMware Workstation  |
| Server            | Windows Server 2025 |
| Client            | Windows 11          |
| Domain Controller | `DC01`              |
| Domain            | `netlab.com`        |
| Server IP         | `192.168.10.10`     |
| Network           | VMnet2 - Host-Only  |
| Subnet            | `192.168.10.0/24`   |

## **Project Scope**

| Module             | Technical Skills                             |
| ------------------ | -------------------------------------------- |
| Lab Infrastructure | Virtualization and network configuration     |
| Active Directory   | AD DS, users, groups and OUs                 |
| Group Policy       | Centralized management and security policies |
| DNS Server         | DNS zones, records and forwarding            |
| DHCP Server        | Scopes, reservations and IP allocation       |
| File Server        | SMB, NTFS permissions and access control     |
| Print Server       | Printer sharing and access restrictions      |
| Patch Management   | Windows Update policies and WSUS             |
| Backup & Recovery  | System backup and restoration                |
| Troubleshooting    | Network, system and service diagnostics      |



---


## Acknowledgments

**Lecturer:** Samnang Mech

## Author

**Nin Kanong (k4n0ng)**

Network Engineering & Security | System Administration | Cybersecurity


*Building practical skills. Securing infrastructure. Solving real-world IT challenges.*

----


<p align="center">
    <p> ក្មេងខ្ចិលធ្វើ Assignment </p>
  <img src="https://github.com/user-attachments/assets/9387a62d-d350-41e3-a52c-3aeedb0a3459" alt="Black_Cat" width="165" height="294" />
</p>



---
