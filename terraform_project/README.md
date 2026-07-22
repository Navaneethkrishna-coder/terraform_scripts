# Automated AWS Infrastructure Deployment using Terraform

## 📌 Project Overview

This project demonstrates how to provision AWS infrastructure using **Terraform (Infrastructure as Code)**. The infrastructure includes an **EC2 instance**, a **Security Group**, and an **S3 bucket**. The EC2 instance is automatically configured to install and start **Nginx** using a User Data script during launch.

This project is designed as a beginner-friendly DevOps project and showcases Terraform fundamentals, AWS resource provisioning, and infrastructure automation.

---

## 🎯 Project Objectives

- Provision AWS infrastructure using Terraform.
- Launch an EC2 instance automatically.
- Create and configure a Security Group.
- Create an S3 bucket with versioning enabled.
- Install and start Nginx automatically using User Data.
- Manage infrastructure using Infrastructure as Code (IaC).
- Store the project in GitHub for version control.

---

## 🛠 Technologies Used

- Terraform
- AWS EC2
- AWS S3
- AWS Security Groups
- Ubuntu Linux
- Nginx
- Git
- GitHub

---

## 📁 Project Structure

```
terraform-nginx-project/
│
├── main.tf
├── input.tf
├── output.tf
├── terraform.tfvars
├── userdata.sh
├── README.md
└── .gitignore
```

---

## 🚀 Resources Created

### EC2 Instance

- Launches an Ubuntu EC2 instance.
- Uses a specified key pair for SSH access.
- Automatically executes a User Data script.

### Security Group

Allows:

- SSH (Port 22)
- HTTP (Port 80)

Outbound:

- All traffic allowed.

### S3 Bucket

- Creates an S3 bucket.
- Enables bucket versioning.

### User Data

During EC2 launch, Terraform executes:

- Update package repositories
- Install Nginx
- Enable the Nginx service
- Start the Nginx service

---

## 📥 Input Variables

| Variable | Description |
|----------|-------------|
| aws_region | AWS Region |
| ami_id | Ubuntu AMI ID |
| instance_type | EC2 Instance Type |
| bucket_name | Unique S3 Bucket Name |

---

## 📤 Outputs

Terraform displays:

- EC2 Public IP
- EC2 Public DNS
- S3 Bucket Name

---

## ⚙️ Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Format Terraform files:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

Preview changes:

```bash
terraform plan
```

Create infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

---

## 🔐 Security Group Rules

### Inbound

| Port | Protocol | Purpose |
|------|----------|---------|
| 22 | TCP | SSH Access |
| 80 | TCP | HTTP (Nginx) |

### Outbound

| Port | Protocol | Purpose |
|------|----------|---------|
| All | All | Internet Access |

---

## 🌐 Verify Deployment

### Check EC2 Instance

```bash
terraform output
```

### Connect to EC2

Ubuntu:

```bash
ssh -i terraform-key.pem ubuntu@<PUBLIC_IP>
```

### Verify Nginx

```bash
sudo systemctl status nginx
```

Check installed version:

```bash
nginx -v
```

Open in browser:

```
http://<PUBLIC_IP>
```

If successful, the default Nginx welcome page will be displayed.

---

## 📚 Concepts Learned

- Infrastructure as Code (IaC)
- AWS Provider Configuration
- Variables and Outputs
- Resource Management
- Security Groups
- EC2 Provisioning
- S3 Bucket Creation
- User Data Scripts
- Terraform State Management
- Git Version Control

---

## 📸 Recommended Screenshots

Include the following screenshots in your GitHub repository:

- Terraform Apply Output
- AWS EC2 Dashboard
- AWS S3 Dashboard
- Security Group Rules
- Nginx Welcome Page
- Terraform Output

---

## 🚀 Future Improvements

- Create a custom VPC and Subnet
- Add an Internet Gateway and Route Table
- Use Terraform Modules
- Store Terraform State in an S3 Backend
- Configure Remote State Locking using DynamoDB
- Add IAM Roles for EC2
- Deploy a custom web application instead of the default Nginx page

---

## 👨‍💻 Author

**Navaneeth Krishna**

GitHub: https://github.com/Navaneethkrishna-coder

---

## 📄 License

This project is intended for learning and educational purposes.
