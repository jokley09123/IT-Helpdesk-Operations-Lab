# Project Overview – IT Help Desk Operations Lab

## 1. Introduction

The IT Help Desk Operations Lab is a practical IT infrastructure project designed to simulate a small company's IT environment.

The project demonstrates System Administration and IT Help Desk operations using Windows Server 2022, Windows 11 Pro, and VMware Workstation Pro.

## 2. Project Objectives

- Deploy a Windows Server 2022 Domain Controller.
- Configure Active Directory Domain Services.
- Create and manage organizational units, users, and security groups.
- Configure DNS for domain name resolution.
- Join a Windows 11 client to the domain.
- Create departmental shared folders.
- Configure SMB share and NTFS permissions.
- Test employee access to departmental resources.
- Perform basic troubleshooting and verification.

## 3. Lab Environment

| Component | Configuration |
|---|---|
| Virtualization | VMware Workstation Pro |
| Server | Windows Server 2022 |
| Client | Windows 11 Pro |
| Domain | helpdesk.test |
| Network | Host-Only VMnet1 |
| Server IP | 192.168.66.10 |
| Client IP | 192.168.66.20 |

## 4. Active Directory Structure

The following organizational units were created:

- Company
  - IT
  - Finance
  - HR

Three employee accounts were created:

| Employee | Username | Department |
|---|---|---|
| Ahmed Ali | ahmed.ali | IT |
| Mohamed Hassan | mohamed.hassan | Finance |
| Amina Abdi | amina.abdi | HR |

## 5. Security Groups

The following Global Security Groups were configured:

- GG_IT
- GG_Finance
- GG_HR

Each employee was assigned to the corresponding departmental group.

## 6. File Sharing and Access Control

A shared folder named `CompanyData` was created on DC01.

Departmental folders:

- IT
- Finance
- HR

SMB Share Permissions and NTFS Permissions were configured to control access to departmental resources.

## 7. Help Desk Troubleshooting

A file-access issue was investigated during the lab.

**Issue:** An employee could not access the IT shared folder.

**Root Cause:** The SMB share permissions did not initially allow the required domain user access.

**Resolution:** Domain Users were granted Change access at the share level, while NTFS permissions continued to restrict access by department.

**Verification:** Ahmed Ali could access IT but was denied access to Finance and HR.

## 8. Project Outcome

The lab successfully demonstrated:

- Windows Server administration.
- Active Directory user and group management.
- DNS configuration.
- Windows 11 domain integration.
- Network file sharing.
- NTFS and SMB permission management.
- Help Desk troubleshooting and access verification.

---

**Project:** IT Help Desk Operations Lab  
**Technologies:** Windows Server 2022, Windows 11 Pro, Active Directory, DNS, PowerShell, VMware Workstation Pro
