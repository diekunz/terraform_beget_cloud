# 🚀 Terraform Beget Infrastructure (VPS Provisioning)

This project demonstrates how to provision a VPS on Beget Cloud using Terraform.

The goal is to manage infrastructure as code (IaC), creating reproducible and version-controlled environments.

Official FAQ: https://beget.com/ru/kb/faq/cloud/terraform

---

## 📌 What this project does

- Creates a VPS instance on Beget Cloud
- Uses official Terraform provider for Beget
- Attaches SSH key for access
- Outputs server IP and metadata

---

## 🧱 Tech stack

- Terraform
- Beget Cloud API
- SSH

---

## 📂 Project structure

```bash
├── main.tf # Main infrastructure (VPS)
├── variables.tf # Input variables
├── versions.tf # Provider and Terraform version
├── outputs.tf # Outputs (IP, etc.)
├── terraform.tfvars # Variables (local only, not in git)
```

---

## ⚙️ Requirements

- Terraform >= 1.5
- Beget Cloud account
- Beget API token
- SSH key pair

---

## 🔐 Authentication

You need a Beget API token.

Do NOT hardcode it in files.

Use environment variable:

```bash
export TF_VAR_beget_api_token="YOUR_TOKEN"
```

---

## 🔑 SSH key

Make sure you have a public key:
```bash
ls ~/.ssh/id_ed25519.pub
```

Update path in terraform.tfvars:
```hcl
ssh_public_key_path = "/home/user/.ssh/id_ed25519.pub"
```

---

## 🚀 Usage

1. Initialize Terraform
```bash
terraform init
```

2. Review plan
```bash
terraform plan
```

3. Apply configuration
```bash
terraform apply
```

---

## 📤 Outputs

After apply you will get:
- server_ip — public IP of VPS
- server_id — instance ID
- server_status — current state

---

## 🔍 Example workflow

```bash
terraform init
terraform plan
terraform apply
```

---

## 🧠 What this project demonstrates

- Infrastructure as Code approach on Beget
- Cloud provisioning via API

---

## ⚠️ Notes

- .terraform/ and terraform.tfvars should NOT be committed
- Always review terraform plan before applying
- Destroy resources when not needed to avoid costs

## 🧹 Cleanup

```bash
terraform destroy
```

---

## 📈 Next steps

Planned improvements:
- Add cloud-init / bootstrap script

---

## 💬 Author

Junior DevOps / Infrastructure Engineer in progress 🚧
Building hands-on experience with real-world setups.
