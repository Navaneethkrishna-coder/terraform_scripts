# AWS Infrastructure Automation using Terraform

## 📌 Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to automate the provisioning of AWS resources. It creates an EC2 instance, an S3 bucket with versioning enabled, and configures a Security Group. During instance launch, Nginx is automatically installed using a User Data script.

---

## 🚀 Features

- Launch an EC2 instance
- Create an S3 bucket with versioning
- Configure a Security Group (SSH & HTTP)
- Automatically install and start Nginx
- Manage infrastructure using Terraform

---

## 🛠 Technologies

- Terraform
- AWS EC2
- AWS S3
- AWS Security Groups
- Ubuntu
- Nginx

---

## 📂 Project Structure

```
terraform-aws-ec2-s3-nginx/
├── main.tf
├── input.tf
├── output.tf
├── userdata.sh
├── .gitignore
└── README.md
```

---

## ▶️ Deployment

Initialize Terraform:

```bash
terraform init
```

Preview the deployment:

```bash
terraform plan
```

Create the infrastructure:

```bash
terraform apply
```

Destroy the infrastructure:

```bash
terraform destroy
```

---

## 📤 Outputs

- EC2 Public IP
- EC2 Public DNS
- S3 Bucket Name

---

## 📚 What I Learned

- Infrastructure as Code (IaC)
- AWS resource provisioning
- Terraform variables and outputs
- Security Groups
- User Data automation
- Terraform state management

---

## 📷 Architecture



---

## 👨‍💻 Author

**Navaneeth Krishna**

GitHub: https://github.com/Navaneethkrishna-coder

---

## 📄 License

This project is intended for learning and educational purposes.
