# IT Help Desk Operations Lab
![IT Help Desk Operations Lab](Assets/IT-Help-Desk-Operations-Lab-Banner.png)

A practical IT infrastructure lab built with **Windows Server 2022**, **Windows 11 Pro**, **Active Directory**, **DNS**, and **PowerShell**.

This project simulates a small company IT environment, demonstrating domain management, employee accounts, shared folders, access permissions, and help desk troubleshooting.

## Project Objectives

- Deploy a Windows Server 2022 domain controller.
- Configure Active Directory Domain Services (AD DS).
- Configure DNS for domain name resolution.
- Create organizational units, users, and security groups.
- Configure departmental shared folders and NTFS permissions.
- Join a Windows 11 client to the domain.
- Troubleshoot and document an employee access issue.
- Use PowerShell to generate an Active Directory user report.

## Lab Architecture

```mermaid
flowchart TD
    A[VMware Workstation Pro]
    A --> B[Host-Only Network: VMnet1]
    B --> C[DC01 - Windows Server 2022]
    B --> D[CLIENT01 - Windows 11 Pro]

    C --> E[Active Directory]
    C --> F[DNS]
    C --> G[CompanyData Share]

    D --> H[Domain Employee Login]
    H --> E
    H --> F
    H --> G
```

## Lab Environment

| Component | Configuration |
|---|---|
| Hypervisor | VMware Workstation Pro |
| Network | Host-Only - VMnet1 |
| Subnet | 192.168.66.0/24 |
| Domain | helpdesk.test |
| Domain Controller | DC01 |
| Server OS | Windows Server 2022 |
| Client | Windows 11 Pro |
| DC01 IP | 192.168.66.10 |
| CLIENT01 IP | 192.168.66.20 |
| DNS Server | 192.168.66.10 |
| Default Gateway | Not configured |

## Active Directory Structure

**Domain:** `helpdesk.test`

```text
helpdesk.test
└── Company
    ├── IT
    ├── Finance
    └── HR
```

### Employee Accounts

| Employee | Username | Department |
|---|---|---|
| Ahmed Ali | ahmed.ali | IT |
| Mohamed Hassan | mohamed.hassan | Finance |
| Amina Abdi | amina.abdi | HR |

### Security Groups

| Group | Member |
|---|---|
| GG_IT | Ahmed Ali |
| GG_Finance | Mohamed Hassan |
| GG_HR | Amina Abdi |

## File Sharing and Access Control

A shared folder named `CompanyData` was created on DC01.

```text
C:\CompanyData
├── IT
├── Finance
└── HR
```

Department access is controlled using Active Directory security groups and NTFS permissions.

### Access Verification

Tests were performed from CLIENT01 while signed in as `helpdesk\ahmed.ali`.

| Folder | Access Result |
|---|---|
| IT | Allowed |
| Finance | Access Denied |
| HR | Access Denied |

This confirms that the IT employee can access the IT folder but cannot access other departments' folders.

## Help Desk Ticket #001

**Issue:** Ahmed Ali could not access the IT shared folder.

**Root Cause:** The SMB share permissions did not allow the employee's domain account to access the share.

**Resolution:** Granted `HELPDESK\Domain Users` Change permission at the SMB share level while retaining department-specific NTFS permissions.

**Verification:** IT access succeeded, while Finance and HR access remained denied.

## PowerShell Automation

A PowerShell script was created to:

- Retrieve employee accounts from Active Directory.
- Display account names and enabled status.
- Retrieve members of departmental security groups.
- Generate a readable user management report.

[View User-Management.ps1](Scripts/User-Management.ps1)

## Project Documentation

- [Project Overview](Documentation/Project-Overview.md)
- [Technical Requirements](Documentation/Technical-Requirements.md)
- [Final Project Report](Documentation/Final-Report.md)
- [Network Diagram and Configuration](Architecture/Network-Diagram.md)

## Screenshots

The following screenshots provide evidence of the lab configuration and verification.

1. ![Server Configuration](Screenshots/01-Server-Configuration.png)
2. ![Active Directory](Screenshots/02-Active-Directory.png)
3. ![User Management](Screenshots/03-User-Management.png)
4. ![File Permissions](Screenshots/04-File-Permissions.png)
5. ![Domain Joined Client](Screenshots/05-Domain-Joined.png)
6. ![Final Verification](Screenshots/06-Final-Verification.png)

## Skills Demonstrated

- Windows Server Administration
- Active Directory Management
- DNS Configuration
- User and Group Management
- SMB File Sharing
- NTFS Permissions
- Windows 11 Domain Integration
- PowerShell Administration
- IT Help Desk Troubleshooting
- Technical Documentation

## Project Status

**Completed — Lab configuration and access verification successfully performed.**
