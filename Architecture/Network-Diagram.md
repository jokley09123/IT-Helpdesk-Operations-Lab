# Network Architecture – IT Help Desk Operations Lab

## 1. Project Overview

This document describes the network architecture of the IT Help Desk Operations Lab.

The lab simulates a small company environment using VMware Workstation Pro with two virtual machines.

## 2. Network Configuration

| Configuration | Value |
|---|---|
| Hypervisor | VMware Workstation Pro |
| Network Type | Host-Only |
| Virtual Network | VMnet1 |
| Subnet | 192.168.66.0/24 |
| Subnet Mask | 255.255.255.0 |
| Domain | helpdesk.test |
| Default Gateway | Not configured |

## 3. Network Topology

```mermaid
flowchart TD
    A["VMware Workstation Pro"]
    A --> B["VMnet1 - Host-Only Network"]
    B --> C["DC01 - Windows Server 2022"]
    B --> D["CLIENT01 - Windows 11 Pro"]

    C --- E["IP: 192.168.66.10"]
    C --- F["Active Directory"]
    C --- G["DNS Server"]
    C --- H["CompanyData Shared Folder"]

    D --- I["IP: 192.168.66.20"]
    D --- J["Domain: helpdesk.test"]
    D --- K["Employee Login"]
    
    D -. "DNS Queries / Domain Services / File Access" .-> C
```

## 4. Server Configuration

### DC01 – Domain Controller

- Operating System: Windows Server 2022
- Hostname: DC01
- IPv4 Address: 192.168.66.10
- Domain: helpdesk.test
- Roles: Active Directory Domain Services and DNS
- Shared Folder: CompanyData

### CLIENT01 – Client Computer

- Operating System: Windows 11 Pro
- Hostname: CLIENT01
- IPv4 Address: 192.168.66.20
- DNS Server: 192.168.66.10
- Domain: helpdesk.test

## 5. Network Purpose

The Host-Only network provides communication between the two virtual machines in an isolated lab environment.

CLIENT01 uses DC01 for domain authentication, DNS resolution, and access to authorized shared folders.

## 6. Access Control

Department-based folder permissions are configured for:

- IT
- Finance
- HR

Employees receive access according to their Active Directory security group membership.

---

**Project:** IT Help Desk Operations Lab  
**Environment:** VMware Workstation Pro  
**Domain:** helpdesk.test
