# 🚀 NextOps — Azure Infrastructure Automation with Terraform

<p align="center">
  <img src="https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?style=for-the-badge&logo=terraform&logoColor=white" />
  <img src="https://img.shields.io/badge/Microsoft%20Azure-Cloud%20Platform-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white" />
  <img src="https://img.shields.io/badge/DevOps-Automation-2496ED?style=for-the-badge&logo=docker&logoColor=white" />
  <img src="https://img.shields.io/badge/GitHub-Version%20Control-181717?style=for-the-badge&logo=github&logoColor=white" />
</p>

<p align="center">
  <b>⚡ Build. Automate. Deploy. Scale.</b>
  <br/>
  A modular, reusable and environment-driven Azure infrastructure automation project powered by Terraform.
</p>

---

## 🌟 Project Overview

**NextOps** is an Infrastructure as Code (IaC) project designed to automate the provisioning and management of Microsoft Azure infrastructure using Terraform.

The project follows a modular architecture, separating reusable infrastructure components from environment-specific configurations to improve scalability, maintainability and reusability.

🎯 The primary objective is to build consistent Azure infrastructure across multiple environments while following DevOps best practices.

## 🏗️ Architecture & Project Structure

```text
nextops-dashboard/
│
├── 📂 environments/
│   ├── 📂 dev/       # Development environment
│   ├── 📂 qa/        # Quality Assurance environment
│   └── 📂 prod/      # Production environment
│
├── 📂 modules/
│   ├── 📂 azurerm_frontend_subnet/
│   ├── 📂 azurerm_linux_virtual_machine/
│   ├── 📂 azurerm_network_interface/
│   ├── 📂 azurerm_resource_group/
│   └── 📂 azurerm_virtual_network/
│
├── 📄 .gitignore
└── 📄 README.md
```

## 🧩 Terraform Modules

| Module | Responsibility |
|---|---|
| 🌐 Resource Group | Azure resource group provisioning |
| 🔗 Virtual Network | Azure networking infrastructure |
| 🖥️ Network Interface | VM network connectivity |
| 💻 Linux Virtual Machine | Linux VM provisioning |
| 📡 Frontend Subnet | Dedicated frontend network subnet |

## ☁️ Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure ☁️ | Cloud infrastructure |
| Terraform 💜 | Infrastructure as Code |
| AzureRM Provider 🔷 | Azure resource management |
| Git & GitHub 🐙 | Source control and collaboration |
| PowerShell ⚡ | Automation and scripting |
| Azure DevOps 🔄 | CI/CD pipeline integration |

## 🌍 Multi-Environment Strategy

NextOps maintains separate configurations for different deployment environments.

- 🧪 **DEV:** Development and infrastructure testing.
- 🔍 **QA:** Validation and quality assurance.
- 🚀 **PROD:** Production infrastructure deployment.

Reusable Terraform modules help maintain consistency across environments while allowing environment-specific configurations.

## ⚙️ Getting Started

### 1️⃣ Prerequisites

Ensure the following tools are installed:

- Terraform CLI
- Azure CLI
- Git
- Active Azure subscription

### 2️⃣ Clone the Repository

```bash
git clone https://github.com/swatissingh1206-collab/nextops.git

cd nextops
```

### 3️⃣ Authenticate with Azure

```bash
az login
```

### 4️⃣ Navigate to an Environment

```bash
cd environments/dev
```

### 5️⃣ Initialize Terraform

```bash
terraform init
```

### 6️⃣ Validate Configuration

```bash
terraform validate
```

### 7️⃣ Review Infrastructure Plan

```bash
terraform plan
```

### 8️⃣ Deploy Infrastructure

```bash
terraform apply
```

### 9️⃣ Destroy Infrastructure (when no longer required)

```bash
terraform destroy
```

⚠️ Always review the execution plan before applying or destroying infrastructure.

*Note: Commands assume the environment directory contains the required Terraform configuration and provider authentication is configured.*

## 🔐 Security & Best Practices

Security is an important part of the NextOps infrastructure design.

- 🔒 Never commit passwords, API keys or Azure credentials.
- 🛡️ Exclude Terraform state files from source control.
- 🔑 Use secure authentication mechanisms.
- 📦 Keep reusable infrastructure components inside modules.
- 🧹 Maintain a clean Git repository.
- 🔍 Review Terraform plans before deployment.
- 🔐 Use remote state with appropriate access controls for team environments.

## 🚀 Project Roadmap

- [x] Modular Terraform project structure
- [x] Environment separation (DEV, QA, PROD)
- [x] Azure infrastructure modules
- [x] GitHub repository integration
- [ ] Terraform CI pipeline using Azure DevOps
- [ ] Terraform security scanning with tfsec
- [ ] TFLint integration
- [ ] Gitleaks secret detection
- [ ] Manual approval before production deployment
- [ ] Remote Terraform state management
- [ ] Infrastructure monitoring and observability

## 💡 Why NextOps?

NextOps demonstrates practical implementation of:

✨ Infrastructure as Code  
✨ Modular Terraform architecture  
✨ Azure cloud infrastructure automation  
✨ Multi-environment management  
✨ DevOps engineering practices  
✨ Secure and repeatable infrastructure deployment  

## 👩‍💻 Author

**Swati Singh**

DevSecOps Engineer | Azure | Terraform | Kubernetes | CI/CD | Infrastructure Automation

🔗 GitHub: [@swatissingh1206-collab](https://github.com/swatissingh1206-collab)

---

<p align="center">
  💜 <b>Automating Infrastructure. Simplifying Operations. Engineering What's Next.</b> 🚀
  <br/><br/>
  ⭐ If you find this project interesting, consider giving it a star!
</p>