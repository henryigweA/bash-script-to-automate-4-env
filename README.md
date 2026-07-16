# Azure Multi-Environment Provisioning Script

A Bash script that automates the creation of isolated Azure infrastructure for **four environments** — `test`, `prod`, `dev`, and `uat` — using the Azure CLI (`az`).

For each environment, the script spins up its own resource group containing a virtual network, two subnets, a network security group, two public IPs, two NICs, and a Linux virtual machine with two network interfaces attached.

## What It Creates (per environment)

| Resource | Naming pattern | Notes |
|---|---|---|
| Resource Group | `<ProjectName>-<env>-RG` | Container for all resources below |
| Virtual Network | `<ProjectName>-<env>-VNET` | Address space `10.0.0.0/16` |
| Subnet 1 | `<ProjectName>-<env>-SUBNET1` | `10.0.0.0/24`, created with the VNet |
| Subnet 2 | `<ProjectName>-<env>-SUBNET2` | `10.0.1.0/24`, added afterward |
| Public IP 1 | `<ProjectName>-<env>-PIP` | Standard SKU |
| Public IP 2 | `<ProjectName>-<env>-PIP2` | Standard SKU |
| Network Security Group | `<ProjectName>-<env>-NSG` | Allows inbound SSH (port 22) |
| NIC 1 | `<ProjectName>-<env>-NIC` | Binds Subnet1 + NSG + Public IP 1 |
| NIC 2 | `<ProjectName>-<env>-NIC2` | Binds Subnet2 + NSG + Public IP 2 |
| Storage account name | `<projectname><env>storage` | Lowercased (variable is generated but not currently used to create a resource) |
| Virtual Machine | `<ProjectName>-<env>-VM` | Ubuntu 22.04, size `Standard_B2s_v2`, both NICs attached, SSH key auth |

This repeats identically for all four environments, giving you fully separated, same-shaped infrastructure per environment.

## Prerequisites

- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli) installed
- Logged in via `az login`, with an active subscription selected
- Sufficient permissions to create resource groups, networking resources, and VMs
- Bash shell (Linux, macOS, or WSL on Windows)

## Usage

```bash
chmod +x create-environments.sh
./create-environments.sh
```

You will be prompted for:

1. **New Project Name** — a short, unique name used as a prefix for every resource (e.g. `contoso`)
2. **Valid Resource Group location** — an Azure region (e.g. `eastus`, `westeurope`)

The script then loops through `test`, `prod`, `dev`, and `uat`, creating the full resource set for each one, printing `confirming creating...` after each environment completes.

⚠️ **SSH keys**: `--generate-ssh-keys` will create a new key pair if one doesn't already exist at `~/.ssh/id_rsa`, or reuse the existing one. Save/back up your private key — it's the only way to log in to the VMs afterward.

## Example