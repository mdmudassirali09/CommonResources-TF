# Running Terraform Code

This guide explains how to set up and run Terraform code from scratch.

---

## 📦 Prerequisites

Before running Terraform, make sure you have:

1. **Terraform Installed**
   - Download and install from: [Terraform Downloads](https://developer.hashicorp.com/terraform/downloads)  
   - Verify installation:
     ```bash
     terraform -version
     ```

2. **Azure CLI Login**:
   - **Azure CLI**: [Install Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)  
     ```bash
     az login
     ```

3. **Credentials**  
   - Ensure you have correct access keys, service principals, or IAM roles configured.

---

## 🚀 Steps to Run Terraform Code

### 1️⃣ Change Module Working Directory
Change directory to the Module folder:
```bash
cd /module-name
```

### 2️⃣ Set Variables
Copy the module `terraform.tfvars.example` file to `terraform.tfvars`, then update only your local copy.
Do not commit real credentials, IDs, tokens, or emails.

For ```/CommonResources/terraform.tfvars.example```
```hcl
// Enable or Disable modules
selector = {
  "rg"     = "Yes" // Create Resource Group
  "groups" = "Yes" // Create AD Groups and Role Assignments
  "vnet"   = "Yes" // Create VNet, Subnets and Peering
  "apps"   = "Yes" // Create AD Apps and Secret
  "spn"    = "Yes" // Create DevOps Service Connection on Deployment App
}

// Mandatory for all modules
subscription_id = "00000000-0000-0000-0000-000000000000"
tenant_id       = "00000000-0000-0000-0000-000000000000"
rg_name  = "example-rg"
location = "eastus"

// Set if apps module enabled
redirect_uris  = ["https://example.com/"]

// Set if vnet module enabled
address_prefix = "10.0.0.0"
vnet_name      = "example-vnet"
root_vnet_name = "example-root-vnet"

// Set if spn module enabled
pat     = "dummy-personal-access-token"
org     = "example-org"
project = "example-project"
```

For ```/PrivateEndpoints/terraform.tfvars.example```
```hcl
// Enable or Disable modules
selector = {
  "apps" = "Yes" // Create Private Endpoints for App Services
  "blob" = "Yes" // Create Private Endpoints for Storage Accounts
  "sql"  = "Yes" // Create Private Endpoint for SQL Server
}

// Mandatory for all modules
subscription_id         = "subscription-id"
rg_name                 = "my-rg"
vnet_name               = "my-vnet"
twingate_api_token      = "twingate-api-token"
twingate_network        = "example-network"
twingate_remote_network = "example-network"
twingate_group_id       = "group-id"
```

For ```/User/terraform.tfvars.example```
```hcl
// Set User type (New or Guest)
type = "Guest" // Allowed values New or Guest

// Mandatory variables
user_email = "user@example.com"
user_name  = "Example User"
```

### 3️⃣ Initialize the Project
Run inside the Terraform project folder:
```bash
terraform init
```

### 4️⃣ Plan Your Resources
Run inside the Terraform project folder:
```bash
terraform plan
```

### 5️⃣ Create Resources
Run inside the Terraform project folder:
```bash
terraform apply
```