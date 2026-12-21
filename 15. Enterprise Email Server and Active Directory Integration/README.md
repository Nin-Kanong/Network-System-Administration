<h1 align="center"> Enterprise Email Server and Active Directory Integration </h1>


---



**Organization:** NETLAB COMPANY  
**Email Domain:** `k4n0ng.site`  
**Internal AD Domain:** `netlab.com`  
**Project Status:** In Progress

## Project Overview

An enterprise-style email infrastructure project that integrates **Mailcow** with **Microsoft Active Directory** to provide centralized employee identity management and business email services.

The environment uses Debian 13, Docker, Mailcow, and Windows Server 2025. Microsoft Outlook is the planned primary email client, with SOGo available as secondary webmail access.

The project also covers secure external email communication, firewall protection, security monitoring, automation, and disaster recovery.

## Architecture Diagram

```mermaid
flowchart TB
    subgraph INTERNET["Public Internet — Future Phase"]
        EXT["Gmail and External Organizations"]
        DNS["Public DNS<br/>MX • SPF • DKIM • DMARC"]
        MXGW["Public Inbound Mail Gateway<br/>(Planned)"]
        RELAY["Authenticated SMTP Relay<br/>(Planned)"]
    end

    subgraph EDGE["Perimeter Network — Planned"]
        FW["OPNsense Firewall<br/>WAN • LAN • DMZ"]
        VPN["WireGuard VPN Tunnel"]
    end

    subgraph LAB["Private VMware Lab — VMnet2 Host-Only<br/>192.168.10.0/24"]
        subgraph CLIENTS["Employee Access"]
            CLIENT["CLIENT01 • Windows 11<br/>Microsoft Outlook (Next Phase)"]
            SOGO["SOGo Webmail<br/>Secondary Access"]
        end

        DC["DC01 • Windows Server 2025<br/>Active Directory and Internal DNS<br/>192.168.10.10"]

        MAIL["MAIL01 • Debian 13<br/>Mailcow and Docker<br/>192.168.10.40<br/>mail.k4n0ng.site"]

        WAZUH["Wazuh SIEM<br/>(Planned)"]
        N8N["n8n Automation<br/>(Planned)"]
        BACKUP["Backup and Disaster Recovery<br/>(Planned)"]
    end

    CLIENT -->|"IMAP 993 / SMTP 587"| MAIL
    SOGO -->|"HTTPS"| MAIL

    MAIL <-->|"LDAPS 636<br/>Directory Authentication and Synchronization"| DC

    DC -->|"Internal DNS Resolution"| CLIENT
    DC -->|"Internal DNS Resolution"| MAIL

    MAIL -->|"Outbound Email"| FW
    FW -->|"Authenticated SMTP Submission"| RELAY
    RELAY --> EXT

    EXT -->|"Inbound Email"| MXGW
    DNS -.->|"Public Mail Records"| MXGW
    MXGW -->|"Encrypted Connection"| VPN
    VPN --> FW
    FW -->|"Private Mail Forwarding"| MAIL

    DC -.->|"Security Logs"| WAZUH
    MAIL -.->|"Mail Server Logs"| WAZUH
    FW -.->|"Firewall Logs"| WAZUH

    WAZUH -.->|"Security Alerts"| N8N

    DC -.->|"System Backup"| BACKUP
    MAIL -.->|"Mail and Configuration Backup"| BACKUP
    FW -.->|"Firewall Configuration Backup"| BACKUP
```

## Current Implementation

- VMware private lab environment.
- Windows Server 2025 Active Directory and internal DNS.
- Debian 13 mail server.
- Mailcow installation using Docker.
- Active Directory integration through LDAPS.
- Employee mailboxes and department email groups.
- Shared mailbox configuration.
- SOGo webmail access and internal email testing.

## Planned Implementation

- Microsoft Outlook employee deployment.
- Internal email testing through Outlook.
- OPNsense firewall and WireGuard VPN.
- Public SMTP relay and inbound email gateway.
- Public email authentication using SPF, DKIM, and DMARC.
- Wazuh SIEM and centralized monitoring.
- n8n automation.
- Backup and disaster recovery.

## Technology Stack

| Component | Technology |
|---|---|
| Virtualization | VMware Workstation |
| Directory Services | Windows Server 2025 AD DS |
| Mail Server OS | Debian 13 |
| Email Platform | Mailcow |
| Container Platform | Docker |
| Directory Integration | LDAP / LDAPS |
| Employee Email Client | Microsoft Outlook |
| Webmail | SOGo |
| Firewall | OPNsense (Planned) |
| VPN | WireGuard (Planned) |
| SIEM | Wazuh (Planned) |
| Automation | n8n (Planned) |

## Documentation

Detailed implementation guides are organized into numbered project folders:

- [Network and Architecture Design](./03.%20Network%20and%20Architecture%20Design/)
- [Mailcow Installation and Configuration](./07.%20Mailcow%20Installation%20and%20Configuration/)
- [Active Directory LDAP Integration](./10.%20Active%20Directory%20LDAP%20Integration/)
- [Employee Mailbox Management](./11.%20Employee%20Mailbox%20Management/)
- [Microsoft Outlook Configuration](./12.%20Microsoft%20Outlook%20Configuration/)
- [Public Email Communication](./16.%20Public%20Email%20Communication/)
- [SIEM and Centralized Security Monitoring](./18.%20SIEM%20and%20Centralized%20Security%20Monitoring/)


----



**Note:** Components marked as Planned or Next Phase are part of the target architecture and should not be considered deployed until implemented and tested.
