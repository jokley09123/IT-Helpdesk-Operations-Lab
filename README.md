# IT Help Desk Operations Lab

![IT Help Desk Operations Lab](Assets/IT-Help-Desk-Operations-Lab-Banner.png)

![Status](https://img.shields.io/badge/Status-Completed-success)
![Windows Server](https://img.shields.io/badge/Windows_Server-2022-0078D4?logo=windows)
![Active Directory](https://img.shields.io/badge/Active_Directory-Configured-2F6DB5)
![DNS](https://img.shields.io/badge/DNS-Configured-blue)
![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?logo=powershell)
           ![VMware](https://img.shields.io/badge/VMware-Workstation-607078?logo=vmware)

A hands-on **IT Help Desk and System Administration Lab** built using **Windows Server 2022**, **Windows 11 Pro**, **VMware Workstation Pro**, **Active Directory Domain Services (AD DS)**, **DNS**, and **PowerShell**.

This project demonstrates a simulated corporate IT environment, covering domain controller configuration, Active Directory user and group management, departmental file sharing, NTFS permissions, access verification, and practical help desk troubleshooting. It also includes PowerShell automation to support user management and administrative reporting.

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

![IT Help Desk Lab Architecture](Assets/Lab-Architecture.png)

## Lab Environment

| Component         | Configuration          |
| ----------------- | ---------------------- |
| Hypervisor        | VMware Workstation Pro |
| Network           | Host-Only - VMnet1     |
| Subnet            | 192.168.66.0/24        |
| Domain            | helpdesk.test          |
| Domain Controller | DC01                   |
| Server OS         | Windows Server 2022    |
| Client            | Windows 11 Pro         |
| DC01 IP           | 192.168.66.10          |
| CLIENT01 IP       | 192.168.66.20          |
| DNS Server        | 192.168.66.10          |
| Default Gateway   | Not configured         |

## Implementation Steps

The lab was implemented through the following stages:

1. **Virtual Environment Setup** – Prepared Windows Server 2022 and Windows 11 Pro virtual machines in VMware Workstation Pro.
2. **Server Configuration** – Configured DC01 with a static IP address and deployed Active Directory Domain Services.
3. **DNS Configuration** – Configured DNS to support internal domain name resolution.
4. **Active Directory Management** – Created organizational units, employee accounts, and departmental security groups.
5. **Client Integration** – Configured CLIENT01 and joined it to the `helpdesk.test` domain.
6. **File Sharing Configuration** – Created departmental shared folders and assigned NTFS permissions.
7. **PowerShell Administration** – Created a script to retrieve Active Directory user and group information.
8. **Testing and Verification** – Tested domain connectivity, user access, and departmental folder permissions.

## Network Diagram

![IT Help Desk Network Diagram](Architecture/Network-Diagram.png)

The network diagram presents the infrastructure of the IT Help Desk Operations Lab, deployed in VMware Workstation Pro using an isolated Host-Only network (VMnet1).

The environment consists of two virtual machines: DC01, running Windows Server 2022, and CLIENT01, running Windows 11 Pro. DC01 serves as the Domain Controller, providing Active Directory Domain Services (AD DS) and DNS for the `helpdesk.test` domain.

CLIENT01 is connected to the domain and communicates with DC01 to authenticate users and access the `CompanyData` shared folder. Department-level access is managed through Active Directory security groups and NTFS permissions.

Both virtual machines operate within the `192.168.66.0/24` subnet, with DC01 configured as the DNS server.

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

| Employee       | Username       | Department |
| -------------- | -------------- | ---------- |
| Ahmed Ali      | ahmed.ali      | IT         |
| Mohamed Hassan | mohamed.hassan | Finance    |
| Amina Abdi     | amina.abdi     | HR         |

### Security Groups

| Group      | Member         |
| ---------- | -------------- |
| GG_IT      | Ahmed Ali      |
| GG_Finance | Mohamed Hassan |
| GG_HR      | Amina Abdi     |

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

Tests were performed from CLIENT01 while signed in as `HELPDESK\ahmed.ali`.

| Folder  | Access Result |
| ------- | ------------- |
| IT      | Allowed       |
| Finance | Access Denied |
| HR      | Access Denied |

This confirms that the IT employee can access the IT folder but cannot access other departments' folders.

## Validation and Testing

The following checks were performed to verify the lab configuration:

| Test                  | Expected Result                  | Status |
| --------------------- | -------------------------------- | ------ |
| DNS Name Resolution   | Domain resolves correctly        | Passed |
| Domain Connectivity   | CLIENT01 communicates with DC01  | Passed |
| Domain Membership     | CLIENT01 joined to helpdesk.test | Passed |
| User Authentication   | Domain user login works          | Passed |
| IT Folder Access      | Ahmed Ali can access IT          | Passed |
| Finance Folder Access | Ahmed Ali is denied access       | Passed |
| HR Folder Access      | Ahmed Ali is denied access       | Passed |

All listed tests were completed successfully.

## Help Desk Ticket #001

**Issue:** Ahmed Ali could not access the IT shared folder.

**Root Cause:** The SMB share permissions did not allow the employee's domain account to access the share.

**Resolution:** Granted `HELPDESK\Domain Users` Change permission at the SMB share level while retaining department-specific NTFS permissions.

**Verification:** IT access succeeded, while Finance and HR access remained denied.

## Lessons Learned

Through this project, I gained practical experience in:

- Deploying and managing a Windows Server domain controller.
- Understanding Active Directory organizational units, users, and security groups.
- Configuring DNS for internal domain services.
- Understanding the difference between SMB share permissions and NTFS permissions.
- Applying role-based access control through departmental security groups.
- Troubleshooting domain authentication and shared folder access issues.
- Using PowerShell to support administrative reporting.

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

1.![Server Configuration](Screenshots/01-Server-Configuration.png)
2. ![Active Directory](Screenshots/02-Active-Directory.png)
3.![User Management](Screenshots/03-User-Management.png)
4. ![File Permissions](Screenshots/04-File-Permissions.png)
5.![Domain Joined Client](Screenshots/05-Domain-Joined.png)
6.![Final Verification](Screenshots/06-Final-Verification.png)

## Repository Structure

```text
IT-Helpdesk-Operations-Lab/
│
├── README.md
│
├── Assets/
│   ├── IT-Help-Desk-Operations-Lab-Banner.png
│   └── Lab-Architecture.png
│
├── Architecture/
│   ├── Network-Diagram.png
│   └── Network-Diagram.md
│
├── Documentation/
│   ├── Project-Overview.md
│   ├── Technical-Requirements.md
│   └── Final-Report.md
│
├── Scripts/
│   └── User-Management.ps1
│
└── Screenshots/
    ├── 01-Server-Configuration.png
    ├── 02-Active-Directory.png
    ├── 03-User-Management.png
    ├── 04-File-Permissions.png
    ├── 05-Domain-Joined.png
    └── 06-Final-Verification.png
```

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

## Future Improvements

Potential improvements for future versions of this lab include:

- Implementing Group Policy Objects (GPO) for centralized endpoint management.
- Automating employee account creation and onboarding with PowerShell.
- Configuring centralized event log monitoring.
- Implementing and testing a backup and recovery strategy.
- Expanding the lab with additional help desk support scenarios.

## Project Status

**Completed — Lab configuration and access verification successfully performed.**

## Project Information

**Project:** IT Help Desk Operations Lab  
**Focus:** IT Help Desk & System Administration  
**Platform:** VMware Workstation Pro  
**Server:** Windows Server 2022  
**Client:** Windows 11 Pro  
**Author:** Abdirahman Abdulahi Kasim

**Learn • Practice • Configure • Troubleshoot • Improve**
