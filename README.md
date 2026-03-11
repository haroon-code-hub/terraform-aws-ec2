# Terraform AWS EC2 Infrastructure

This project demonstrates how to provision and manage AWS infrastructure using **Terraform Infrastructure as Code (IaC)**.  
The project deploys an **EC2 instance on AWS** and manages it through Terraform workflows.

The goal of this project is to practice real-world DevOps concepts such as **Infrastructure as Code, cloud provisioning, and reproducible infrastructure deployments**.

---

# Project Overview

This Terraform configuration:

- Configures the AWS provider
- Retrieves the active AWS region dynamically
- Provisions an EC2 instance
- Outputs useful infrastructure information
- Demonstrates the standard Terraform workflow used in DevOps environments

This project represents a **minimal but production-style Terraform setup** for managing cloud infrastructure.

---

# Technologies Used

- Terraform
- AWS EC2
- AWS CLI
- Infrastructure as Code (IaC)
- Git & GitHub

---

# Architecture
Local Machine
│
│ Terraform CLI
│
▼
AWS Provider
│
▼
EC2 Instance

Terraform communicates with AWS through the **AWS provider** and creates infrastructure defined in `.tf` configuration files.

---

# Project Structure
tf-aws-ec2
│
├── main.tf
├── variables.tf
├── outputs.tf
├── .gitignore
└── README.md


**main.tf**  
Defines the AWS provider and EC2 instance.

**variables.tf**  
Contains configurable input variables.

**outputs.tf**  
Displays useful information after infrastructure is created.

---

# Prerequisites

Before running this project you need:

- Terraform installed
- AWS account
- AWS CLI installed
- AWS credentials configured

Configure credentials using:

```bash
aws configure

Verify the connection:

aws sts get-caller-identity
