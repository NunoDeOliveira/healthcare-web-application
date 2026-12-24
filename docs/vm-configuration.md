## This file contains the VM configuration and administration


## Objective

Deploy an Ubuntu Linux backend VM using an existing Azure infrastructure. 
This guide follows the same steps used by an Azure administrator. 


## VM Configuration

| Parameter | Value |
|---|---|
| Name | `vm-medicore-backend` |
| Region | Spain Central (`spaincentral`) |
| Zone | `2` |
| Resource Group | `rg-medicore-app` |
| VNet | `medicore-vnet` |
| Subnet | `backend-subnet` |
| Static private IP | `10.0.1.84` |
| Public IP | None |
| Authentication | SSH key |
| Operating system | Ubuntu 24.04 LTS |
| Size | `Standard_B2ls_v2` |
| OS disk | Standard SSD, 30 GiB |

---

## 1. Verify Existing Infrastructure

### 1.1. Check the Resource Group

Verify that the Resource Group for the VM already exists.

```bash
az group show \
  --name rg-medicore-app \
  --output table
```

**Parameters:**
- `--name`: Name of the Resource Group.
- `--output table`: Displays the results in table format.

---

### 1.2. Check the Backend Subnet

Verify the subnet configuration before creating the network interface.

```bash
az network vnet subnet show \
  -g rg-medicore-net \
  --vnet-name medicore-vnet \
  -n backend-subnet \
  --query "{Prefix:addressPrefixes,Outbound:defaultOutboundAccess}" \
  -o json
```

**Parameters:**
- `--resource-group`: Resource Group containing the VNet.
- `--vnet-name`: Name of the existing VNet.
- `--name`: Name of the subnet.
- `--query`: Selects the subnet prefix, associated NSG and default outbound access setting.
- `--output json`: Displays the results in JSON format.

---

### 1.3. Check the Network Security Group

Verify that the NSG exists.

```bash
az network nsg show \
  --resource-group rg-medicore-net \
  --name nsg-backend \
  --output table
```

**Parameters:**
- `--resource-group`: Resource Group containing the NSG.
- `--name`: Name of the NSG.
- `--output table`: Displays the results in table format.

Check the custom security rules:

```bash
az network nsg rule list \
  -g rg-medicore-net \
  --nsg-name nsg-backend \
  --include-default \
  --query "[].{Name:name,Priority:priority,Direction:direction,Access:access}" \
  -o table
```

**Parameters:**
- `--resource-group`: Resource Group containing the NSG.
- `--nsg-name`: NSG whose custom rules will be listed.
- `--output table`: Displays the results in table format.

**Verify:** Check the security rules before deploying the VM. Remember that Azure also applies default NSG rules.

---

### 1.4. Check VM Size Availability

Verify that the selected VM size is available in Spain Central.

```bash
az vm list-skus \
  --location spaincentral \
  --size Standard_B2ls_v2 \
  --resource-type virtualMachines \
  --output table
```

**Parameters:**
- `--location`: Azure region.
- `--size`: VM size to check.
- `--resource-type`: Type of Azure resource.
- `--output table`: Displays the results in table format.

**Verify:** Check the restrictions for availability zone `2`. Also check that the subscription has enough vCPU quota.

---

## 2. Create the Network Interface (NIC)

### 2.1. Get the Subnet ID

The VNet and the VM are in different Resource Groups. We need the full subnet resource ID to connect the NIC to the correct network.

```bash
SUBNET_ID=$(az network vnet subnet show \
  --resource-group rg-medicore-net \
  --vnet-name medicore-vnet \
  --name backend-subnet \
  --query id \
  --output tsv)
```

**Parameters:**
- `--resource-group`: Resource Group containing the VNet.
- `--vnet-name`: Name of the VNet.
- `--name`: Name of the subnet.
- `--query id`: Returns the subnet resource ID.
- `--output tsv`: Returns the ID as plain text.
- `SUBNET_ID`: Bash variable used to save the subnet ID.

---

### 2.2. Create the NIC

Create the network interface and assign a static private IP address.

```bash
az network nic create \
  --resource-group rg-medicore-app \
  --name nic-medicore-backend \
  --location spaincentral \
  --subnet "$SUBNET_ID" \
  --private-ip-address 10.0.1.84
```

**Parameters:**
- `--resource-group`: Resource Group where the NIC will be created.
- `--name`: Name of the NIC.
- `--location`: Azure region.
- `--subnet`: ID of the existing backend subnet.
- `--private-ip-address`: Static private IP assigned to the NIC.

**Expected configuration:**
- NIC: `nic-medicore-backend`.
- Private IP: `10.0.1.84`.
- Subnet: `backend-subnet`.
- Public IP: None.

The NIC uses the NSG already associated with the subnet.

---

### 2.3. Verify the NIC

Check the network interface after creation.

```bash
az network nic show \
  --resource-group rg-medicore-app \
  --name nic-medicore-backend \
  --output json
```

**Parameters:**
- `--resource-group`: Resource Group containing the NIC.
- `--name`: Name of the NIC.
- `--output json`: Displays the NIC configuration in JSON format.

**Verify:**
- Correct private IP address.
- Static IP allocation.
- Correct subnet association.
- No public IP association.

---

## 3. Create the Virtual Machine

Create the Ubuntu VM using the existing network interface.

```bash
az vm create \
  --resource-group rg-medicore-app \
  --name vm-medicore-backend \
  --location spaincentral \
  --zone 2 \
  --size Standard_B2ls_v2 \
  --image Ubuntu2404 \
  --admin-username azureuser \
  --authentication-type ssh \
  --generate-ssh-keys \
  --nics nic-medicore-backend \
  --storage-sku StandardSSD_LRS \
  --os-disk-size-gb 30
```

**Parameters:**
- `--resource-group`: Resource Group where the VM will be created.
- `--name`: Name of the VM.
- `--location`: Azure region.
- `--zone`: Availability zone.
- `--size`: VM hardware configuration.
- `--image`: Ubuntu Server 24.04 image.
- `--admin-username`: Linux administrator username.
- `--authentication-type ssh`: Uses SSH key authentication.
- `--generate-ssh-keys`: Generates SSH keys if needed or uses existing default keys.
- `--nics`: Attaches the existing network interface.
- `--storage-sku`: OS disk storage type.
- `--os-disk-size-gb`: OS disk size in GB.

**Expected result:** The VM is created using the existing NIC and private IP.

---

## 4. Verify the Virtual Machine

Check the VM state and IP configuration.

```bash
az vm show \
  --resource-group rg-medicore-app \
  --name vm-medicore-backend \
  --show-details \
  --query "{State:powerState,PrivateIP:privateIps,PublicIP:publicIps,Size:hardwareProfile.vmSize,Location:location,Zone:zones[0]}" \
  --output table
```

**Parameters:**
- `--resource-group`: Resource Group containing the VM.
- `--name`: Name of the VM.
- `--show-details`: Includes additional VM information.
- `--query`: Selects the power state, private IP and public IP.
- `--output table`: Displays the results in table format.

**Expected result:**
- VM state: `VM running`.
- Private IP: `10.0.1.84`.
- Public IP: None.

---

## 5. Configure access from port 22 and and Administrators

Congigure inband role in security groups

- Origen:
- Destination: 10.0.1.84
- Port of destination: 22/TCP
- Acction: Allow
- Priority: 100

```bash

```

---

Allow SSH only from MY_IP:

```bash
MY_IP=$(curl -4fsS https://api.ipify.org)
echo "$MY_IP"
```

```bash
az network nsg rule create \
  -g rg-medicore-net \
  --nsg-name nsg-backend \
  -n Allow-SSH-Temporary \
  --priority 100 \
  --direction Inbound \
  --access Allow \
  --protocol Tcp \
  --source-address-prefixes "$MY_IP/32" \
  --destination-address-prefixes 10.0.1.84 \
  --destination-port-ranges 22 \
  -o none
```

---

## 6. Shutting down VM

```bash
az vm start \
  -g rg-medicore-app \
  -n vm-medicore-backend
```

---


## 7. Administration Notes

The VM has no public IP address. Remote SSH access requires a private connection to the VNet or a temporary secure access method.

The backend subnet also has default outbound access disabled. Internet access requires an explicit outbound connectivity solution.

These requirements must be reviewed before installing software on the VM.




## 7. Resources

- Microsoft Learn — [Create a complete Linux virtual machine with the Azure CLI](https://learn.microsoft.com/en-us/azure/virtual-machines/linux/create-cli-complete).
- Microsoft Learn — [Azure CLI: az network nic](https://learn.microsoft.com/en-us/cli/azure/network/nic?view=azure-cli-latest).
- Microsoft Learn — [Azure CLI: az vm](https://learn.microsoft.com/en-us/cli/azure/vm?view=azure-cli-latest).
- Microsoft Learn — [Create a VM with a static private IP address](https://learn.microsoft.com/en-us/azure/virtual-network/ip-services/virtual-networks-static-private-ip).


