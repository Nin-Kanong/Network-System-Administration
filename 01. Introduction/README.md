<h1 align="center"> Introduction </h1>



---



## 1. What is Network and System Administration?

**Network and System Administration** is the process of installing, configuring, managing, monitoring, securing, and maintaining an organization's computer systems and network infrastructure.

Its primary goal is to ensure that IT infrastructure operates securely, reliably, efficiently, and continuously.



## Network Administration
**Network Administration** focuses on managing network infrastructure and ensuring communication between computers, servers, and other network devices.

Main responsibilities
- Configure routers, switches, and firewalls.
- Manage IP addressing and subnetting.
- Configure VLANs, trunking, STP, and EtherChannel.
- Manage network connectivity and routing.
- Configure VPNs and remote access.
- Monitor network performance.
- Troubleshoot network problems.
- Implement network security policies.



## System Administration
**System Administration** focuses on managing operating systems, servers, user accounts, applications, and system resources.

**Main responsibilities**:
- Install and configure Windows Server and Linux.
- Manage Active Directory Domain Services (AD DS).
- Manage users, groups, and Organizational Units (OUs).
- Configure Group Policy Objects (GPOs).
- Manage DNS and DHCP services.
- Configure file sharing and access permissions.
- Manage system updates and security patches.
- Perform system backup and recovery.
- Monitor system performance and security logs.



## Difference between Network and System Administration

| Feature             | Network Administration           | System Administration                    |
| ------------------- | -------------------------------- | ---------------------------------------- |
| **Main Focus**      | Network infrastructure           | Servers and operating systems            |
| **Devices**         | Routers, switches, firewalls     | Servers and workstations                 |
| **Configuration**   | VLAN, STP, routing, VPN          | AD DS, GPO, DNS, DHCP                    |
| **Security**        | Network access and traffic       | User access and system security          |
| **Monitoring**      | Network traffic and connectivity | System resources and event logs          |
| **Troubleshooting** | Network connectivity issues      | Operating system and service issues      |
| **Tools**           | Wireshark, Cisco IOS, Nmap       | Server Manager, PowerShell, Event Viewer |



## Network and System Architecture

<img width="3674" height="978" alt="mermaid-diagram" src="https://github.com/user-attachments/assets/0214b1a5-a7af-487e-ac86-98b309e5e1be" />


````mermaid
flowchart TD
    A["Network & System Administration"]
    B["Network Administration"]
    C["System Administration"]

    A --> B
    A --> C

    B --> D["Routers & Switches"]
    B --> E["VLAN & Routing"]
    B --> F["Firewall & VPN"]
    B --> G["Network Monitoring"]

    C --> H["Windows Server & Linux"]
    C --> I["Active Directory & GPO"]
    C --> J["DNS & DHCP"]
    C --> K["Backup & Recovery"]

    D --> L["Secure & Reliable IT Infrastructure"]
    E --> L
    F --> L
    G --> L
    H --> L
    I --> L
    J --> L
    K --> L

    classDef main fill:#1e293b,stroke:#64748b,color:#f8fafc
    classDef network fill:#172554,stroke:#3b82f6,color:#dbeafe
    classDef system fill:#3b0764,stroke:#a855f7,color:#e9d5ff
    classDef result fill:#052e16,stroke:#22c55e,color:#bbf7d0

    class A main
    class B,D,E,F,G network
    class C,H,I,J,K system
    class L result

````


























