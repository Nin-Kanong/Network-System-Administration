<h1 align="center"> Enterprise Email Server and Active Directory Integration </h1>


---



**Organization:** NETLAB COMPANY  
**Email Domain:** `k4n0ng.site`  
**Internal AD Domain:** `netlab.com`  
**Project Status:** In Progress

> **Note: **`k4n0ng.site` is used for the email domain because it is the domain currently registered and owned for this project. In a production scenario, the organization could register and use `netlab.com` as its public email domain instead.

## Project Overview

An enterprise-style email infrastructure project that integrates **Mailcow** with **Microsoft Active Directory** to provide centralized employee identity management and business email services.

The environment uses Debian 13, Docker, Mailcow, and Windows Server 2025. Microsoft Outlook is the planned primary email client, with SOGo available as secondary webmail access.

The project also covers secure external email communication, firewall protection, security monitoring, automation, and disaster recovery.

## Architecture Diagram

<img width="3730" height="3772" alt="image" src="https://github.com/user-attachments/assets/5f32f3bc-2636-4abd-8a96-b09ac1b0433e" />


---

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
