#!/usr/bin/bash

#this let you enter a location and a uniques name accross your resources
read -p "Enter New Project Name: " zname
read -p "Enter Valid Resourcegroup location: " zgroup

environments=("test" "prod" "dev" "uat") #4 automated environment for azure Resource group

for env in "${environments[@]}";
do
  #safely catch errors and exit the script if any command fails
  set -euo pipefail

  zlocation="$zgroup"
  rgname="$zname"-"${env}"-RG
  vnetname="$zname"-"${env}"-VNET
  nsgname="$zname"-"${env}"-NSG
  zsubnet1="$zname"-"${env}"-SUBNET1
  zsubnet2="$zname"-"${env}"-SUBNET2
  zpublicip="$zname"-"${env}"-PIP
  zpublicip2="$zname"-"${env}"-PIP2
  znic="$zname"-"${env}"-NIC
  znic2="$zname"-"${env}"-NIC2
  zstorage1=$(echo "${zname}${env}storage" | tr '[:upper:]' '[:lower:]')
  zvm="$zname"-"${env}"-VM

#creating the resource group to house the other resources
  az group create \
  --name $rgname \
  --location $zlocation

#creating a vnet inside the same resource group
  az network vnet create \
  --resource-group $rgname \
  --name $vnetname \
  --address-prefix 10.0.0.0/16 \
  --subnet-name $zsubnet1 \
  --subnet-prefixes 10.0.0.0/24

#creates a public ip address for the subnet attached to the subnet of the vnet
  az network public-ip create \
  --resource-group $rgname \
  --name $zpublicip \
  --sku standard

#creating a second subnet to attach to the vnet
  az network vnet subnet create \
  --resource-group $rgname \
  --vnet-name $vnetname \
  --name $zsubnet2 \
  --address-prefixes 10.0.1.0/24

#creating a public ip address for the second subnet
  az network public-ip create \
  --resource-group $rgname \
  --name $zpublicip2 \
  --sku standard

#creating a network security group to be attached to the two subnets
  az network nsg create \
  --resource-group $rgname \
  --name $nsgname

#create a nsg rule that allow ssh for the two subnet that it would be attached to
  az network nsg rule create \
  --resource-group $rgname \
  --nsg $nsgname \
  --name Allowssh \
  --direction inbound \
  --priority 1000 \
  --destination-port-ranges 22 \
  --access Allow \
  --protocol Tcp

#creating the first nic to interlink the vnet, nsg, the 1st subnet, the 1st public ip address
  az network nic create \
  --resource-group $rgname \
  --name $znic \
  --vnet-name $vnetname \
  --subnet $zsubnet1 \
  --network-security-group $nsgname \
  --public-ip-address $zpublicip

#creating the second nic to interlink the vnet, nsg, the 2nd subnet, the 2nd public ip address
  az network nic create \
  --resource-group $rgname \
  --name $znic2 \
  --vnet-name $vnetname \
  --subnet $zsubnet2 \
  --network-security-group $nsgname \
  --public-ip-address $zpublicip2

#creating the virtual machine with two nic attached and a ssh authentication type and keys
  az vm create \
  --resource-group $rgname \
  --name $zvm \
  --nics $znic $znic2 \
  --authentication-type ssh \
  --generate-ssh-keys \
  --admin-username azureuser \
  --image ubuntu2204 \
  --size Standard_B2s_v2

  echo "confirming creating..."

done

echo " $env creation confirmed!"