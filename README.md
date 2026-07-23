# Azure Multi-Environment Infrastructure Deployment Script

## Overview

This Bash script automates the deployment of Azure infrastructure for multiple environments using the Azure CLI.

Instead of creating resources manually, the script creates the same infrastructure for the following environments:

- Test (`test`)
- Production (`prod`)
- Development (`dev`)
- User Acceptance Testing (`uat`)

Each environment gets its own Resource Group and networking resources.

---

## Prerequisites

Before running the script, ensure you have:

- An active Azure subscription
- Azure CLI installed
- Logged into Azure

```bash
az login
```

Verify your subscription:

```bash
az account show
```

---

## Resources Created

For each environment, the script creates:

- Resource Group
- Virtual Network (VNet)
- Subnet 1
- Subnet 2
- Network Security Group (NSG)
- SSH Rule (Port 22)
- Public IP Address 1
- Public IP Address 2
- Network Interface 1
- Network Interface 2
- Ubuntu 22.04 Virtual Machine
- Storage account name (generated for future use)

---

## Naming Convention

If the project name entered is:

```
demo
```

The script creates resources like:

| Resource | Example Name |
|----------|--------------|
| Resource Group | demo-test-RG |
| VNet | demo-test-VNET |
| NSG | demo-test-NSG |
| Subnet 1 | demo-test-SUBNET1 |
| Subnet 2 | demo-test-SUBNET2 |
| Public IP 1 | demo-test-PIP |
| Public IP 2 | demo-test-PIP2 |
| NIC 1 | demo-test-NIC |
| NIC 2 | demo-test-NIC2 |
| VM | demo-test-VM |

The same naming pattern is repeated for **prod**, **dev**, and **uat**.

---

## How to Run

1. Make the script executable.

```bash
chmod +x deploy.sh
```

2. Run the script.

```bash
./deploy.sh
```

3. Enter:

- A unique project name
- A valid Azure region

Example:

```
Enter New Project Name: demo
Enter Valid Resourcegroup location: eastus
```

---

## Virtual Machine Configuration

Each VM is created with:

- Ubuntu Server 22.04
- Size: Standard_B2s_v2
- SSH authentication
- Auto-generated SSH keys
- Username:

```
azureuser
```

---

## Network Configuration

### Virtual Network

```
10.0.0.0/16
```

### Subnets

Subnet 1

```
10.0.0.0/24
```

Subnet 2

```
10.0.1.0/24
```

---

## Security

The script creates an NSG rule that allows SSH access.

| Protocol | Port | Access |
|----------|------|--------|
| TCP | 22 | Allow |

---

## Error Handling

The script uses:

```bash
set -euo pipefail
```

This ensures that:

- The script stops if any command fails.
- Undefined variables are treated as errors.
- Pipeline failures are detected.

---

## Example Deployment

Running the script once creates infrastructure for:

- test
- prod
- dev
- uat

Each environment is isolated in its own Resource Group.

---

## Notes

- Ensure the project name is unique to avoid Azure naming conflicts.
- Verify the Azure region is valid (for example: `eastus`, `uksouth`, `westeurope`).
- SSH keys are automatically generated if they do not already exist.
- The generated storage account name is currently not used but can be referenced for future resource creation.

---

## Author

Created as part of Azure Cloud & DevOps automation practice using Azure CLI and Bash scripting.# Azure Multi-Environment Infrastructure Deployment Script

## Overview

This Bash script automates the deployment of Azure infrastructure for multiple environments using the Azure CLI.

Instead of creating resources manually, the script creates the same infrastructure for the following environments:-

- Test (`test`)
- Production (`prod`)
- Development (`dev`)
- User Acceptance Testing (`uat`)

Each environment gets its own Resource Group and networking resources.

---

## Prerequisites

Before running the script, ensure you have:

- An active Azure subscription
- Azure CLI installed
- Logged into Azure

```bash
az login
```

Verify your subscription:

```bash
az account show
```

---

## Resources Created

For each environment, the script creates:

- Resource Group
- Virtual Network (VNet)
- Subnet 1
- Subnet 2
- Network Security Group (NSG)
- SSH Rule (Port 22)
- Public IP Address 1
- Public IP Address 2
- Network Interface 1
- Network Interface 2
- Ubuntu 22.04 Virtual Machine
- Storage account name (generated for future use)

---

## Naming Convention

If the project name entered is:

```
demo
```

The script creates resources like:

| Resource | Example Name |
|----------|--------------|
| Resource Group | demo-test-RG |
| VNet | demo-test-VNET |
| NSG | demo-test-NSG |
| Subnet 1 | demo-test-SUBNET1 |
| Subnet 2 | demo-test-SUBNET2 |
| Public IP 1 | demo-test-PIP |
| Public IP 2 | demo-test-PIP2 |
| NIC 1 | demo-test-NIC |
| NIC 2 | demo-test-NIC2 |
| VM | demo-test-VM |

The same naming pattern is repeated for **prod**, **dev**, and **uat**.

---

## How to Run

1. Make the script executable.

```bash
chmod +x deploy.sh
```

2. Run the script.

```bash
./deploy.sh
```

3. Enter:

- A unique project name
- A valid Azure region

Example:

```
Enter New Project Name: demo
Enter Valid Resourcegroup location: eastus
```

---

## Virtual Machine Configuration

Each VM is created with:

- Ubuntu Server 22.04
- Size: Standard_B2s_v2
- SSH authentication
- Auto-generated SSH keys
- Username:

```
azureuser
```

---

## Network Configuration

### Virtual Network

```
10.0.0.0/16
```

### Subnets

Subnet 1

```
10.0.0.0/24
```

Subnet 2

```
10.0.1.0/24
```

---

## Security

The script creates an NSG rule that allows SSH access.

| Protocol | Port | Access |
|----------|------|--------|
| TCP | 22 | Allow |

---

## Error Handling

The script uses:

```bash
set -euo pipefail
```

This ensures that:

- The script stops if any command fails.
- Undefined variables are treated as errors.
- Pipeline failures are detected.

---

## Example Deployment

Running the script once creates infrastructure for:

- test
- prod
- dev
- uat

Each environment is isolated in its own Resource Group.

---

## Notes

- Ensure the project name is unique to avoid Azure naming conflicts.
- Verify the Azure region is valid (for example: `eastus`, `uksouth`, `westeurope`).
- SSH keys are automatically generated if they do not already exist.
- The generated storage account name is currently not used but can be referenced for future resource creation.

---

## Author

Created as part of Azure Cloud & DevOps automation practice using Azure CLI and Bash scripting.