# Final Project Report – IT Help Desk Operations Lab

## 1. Project Summary

The IT Help Desk Operations Lab was completed using VMware Workstation Pro, Windows Server 2022, and Windows 11 Pro.

The project simulated a small company IT environment with centralized user management, domain authentication, DNS, file sharing, and departmental access control.

## 2. Completed Tasks

| Task | Status |
|---|---|
| VMware Host-Only Network Configuration | Completed |
| Windows Server 2022 Setup | Completed |
| DC01 Hostname Configuration | Completed |
| Active Directory Domain Deployment | Completed |
| DNS Configuration and Verification | Completed |
| Organizational Units Creation | Completed |
| Employee User Accounts Creation | Completed |
| Security Groups Configuration | Completed |
| Windows 11 Domain Join | Completed |
| SMB Shared Folder Configuration | Completed |
| NTFS Permissions Configuration | Completed |
| Departmental Access Testing | Completed |

## 3. Employee Access Verification

Access tests were performed on CLIENT01 using the account `HELPDESK\ahmed.ali`.

| Resource | Expected Access | Actual Result |
|---|---|---|
| IT Folder | Allowed | Allowed |
| Finance Folder | Denied | Denied |
| HR Folder | Denied | Denied |

All three access tests produced the expected results.

## 4. Help Desk Troubleshooting – Ticket #001

**Issue:** Ahmed Ali could not access the IT shared folder.

**Investigation:** The SMB share permissions did not initially provide the required access to domain users.

**Root Cause:** Share-level permissions restricted access.

**Resolution:** Granted Change permission to `HELPDESK\Domain Users` on the CompanyData SMB share.

**Security Control:** Departmental NTFS permissions remained in place.

**Final Verification:** Ahmed Ali successfully accessed IT and received Access Denied for Finance and HR.

## 5. Technical Skills Demonstrated

- Windows Server 2022 Administration
- Active Directory Domain Services
- DNS Administration
- User and Group Management
- Windows 11 Domain Integration
- SMB File Sharing
- NTFS Permissions
- PowerShell Administration
- IT Help Desk Troubleshooting
- Access Control Verification

## 6. Project Evidence

The Screenshots folder contains six screenshots documenting the lab configuration and verification:

1. 01-Server-Configuration.png
2. 02-Active-Directory.png
3. 03-User-Management.png
4. 04-File-Permissions.png
5. 05-Domain-Joined.png
6. 06-Final-Verification.png

## 7. Conclusion

The project successfully demonstrated the deployment and administration of a small Windows-based company network.

It provided practical experience in managing domain users, configuring shared resources, applying departmental permissions, and troubleshooting access issues.

---

**Project Name:** IT Help Desk Operations Lab  
**Domain:** helpdesk.test  
**Server:** Windows Server 2022  
**Client:** Windows 11 Pro  
**Virtualization:** VMware Workstation Pro  
**Project Status:** Completed
