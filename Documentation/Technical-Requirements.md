# Technical Requirements – IT Help Desk Operations Lab

## 1. Hardware Requirements

The lab requires a computer capable of running VMware Workstation Pro and two virtual machines simultaneously.

- 64-bit processor with virtualization support.
- Sufficient RAM for both virtual machines.
- Available storage for Windows Server and Windows 11 virtual disks.
- Network connectivity between the virtual machines.

## 2. Software Requirements

| Software | Purpose |
|---|---|
| VMware Workstation Pro | Virtual machine management |
| Windows Server 2022 | Domain Controller and file server |
| Windows 11 Pro | Domain-joined client |
| PowerShell | Server administration and verification |
| Active Directory Users and Computers | User and group management |

## 3. Network Requirements

| Setting | DC01 | CLIENT01 |
|---|---|---|
| Operating System | Windows Server 2022 | Windows 11 Pro |
| Hostname | DC01 | CLIENT01 |
| IP Address | 192.168.66.10 | 192.168.66.20 |
| Subnet Mask | 255.255.255.0 | 255.255.255.0 |
| DNS Server | 127.0.0.1 (local DNS) | 192.168.66.10 |
| Domain | helpdesk.test | helpdesk.test |

### Virtual Network

- Network Type: Host-Only
- VMware Network: VMnet1
- Subnet: 192.168.66.0/24
- VMware DHCP: Disabled
- Default Gateway: Not configured

## 4. Windows Server Roles

The following server roles and services were configured:

- Active Directory Domain Services (AD DS)
- DNS Server
- File and Storage Services

## 5. Active Directory Requirements

- Domain: helpdesk.test
- NetBIOS Name: HELPDESK
- Organizational Units: Company, IT, Finance, HR
- Employee Accounts: 3
- Security Groups: GG_IT, GG_Finance, GG_HR

## 6. File Server Requirements

- Shared Folder: CompanyData
- Department Folders: IT, Finance, HR
- SMB Share Permissions: Configured
- NTFS Permissions: Configured
- Department-based access restrictions: Verified

## 7. Client Requirements

- Windows 11 Pro
- Static IPv4 configuration
- DNS pointing to DC01
- Joined to helpdesk.test
- Employee domain login verified

---

**Project:** IT Help Desk Operations Lab  
**Documentation:** Technical Requirements  
**Environment:** VMware Workstation Pro
