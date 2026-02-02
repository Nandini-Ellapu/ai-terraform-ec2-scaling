# 🚀 AI-Driven EC2 Auto Scaling using Terraform

## 📌 Project Overview

This project demonstrates how Infrastructure as Code (Terraform) can be combined with an AI-style decision script to automatically scale AWS EC2 instances using an Auto Scaling Group.

A Python script simulates an AI prediction and updates the required infrastructure capacity. Terraform reads this value and applies scaling changes automatically in AWS.

This project shows a practical integration pattern between AI decision logic and cloud infrastructure automation.

---

## 🧠 Architecture Flow

```
AI Decision Script
      ↓
updates terraform.tfvars
      ↓
Terraform Apply
      ↓
AWS Auto Scaling Group
      ↓
EC2 Instances Scale Up/Down
```

---

## 🛠 Technologies Used

- Terraform
- AWS EC2
- AWS Auto Scaling Groups
- Launch Templates
- Python
- Infrastructure as Code (IaC)
- AWS CLI
- Git

---

## ✅ Features

- Terraform-based EC2 provisioning
- Auto Scaling Group configuration
- Launch Template with instance tagging
- Variable-driven desired capacity
- Python AI decision script
- Dynamic scale up / scale down testing
- Automated infrastructure adjustment pattern
- Clean IaC structure for reproducibility

---

## 📦 Infrastructure Created

Terraform provisions:

- EC2 Launch Template
- Auto Scaling Group
- EC2 Instances (dynamic count)
- Instance Name & Project tags

---

## ⚙️ Prerequisites

Install and configure the following:

- AWS Account
- Terraform
- AWS CLI
- Python 3.x
- Git

Configure AWS CLI:

```
aws configure
```

Enter your credentials and region (example: us-east-1).

---

## 📁 Project Structure

```
ai-terraform-ec2-scaling/
│
├── main.tf
├── variables.tf
├── terraform.tfvars.example
├── ai_decision.py
├── .gitignore
└── README.md
```

---

## ▶️ How to Run the Project

### 1️⃣ Initialize Terraform

```
terraform init
```

---

### 2️⃣ First Infrastructure Apply

```
terraform apply
```

Type:

```
yes
```

Result:

- Launch template created
- Auto Scaling Group created
- 1 EC2 instance launched

---

### 3️⃣ Run AI Decision Script

Example — scale to 4 instances:

```
python ai_decision.py 4
```

This updates the desired capacity value inside terraform.tfvars.

---

### 4️⃣ Apply Scaling Change

```
terraform apply
```

Terraform detects the capacity change and updates the Auto Scaling Group.

---

## 🔽 Scale Down Test

```
python ai_decision.py 2
terraform apply
```

Auto Scaling Group reduces EC2 instances accordingly.

---

## 🧪 Example Real-World Use Case

If an AI model predicts increased application traffic:

- AI updates required server count
- Terraform reads new capacity value
- Auto Scaling Group launches additional EC2 instances
- No manual intervention required

---

## 🎯 Why This Project Matters

This project demonstrates how AI-driven decisions can be integrated with Infrastructure as Code to:

- Reduce manual cloud operations
- Enable predictive scaling
- Improve response time
- Optimize infrastructure cost
- Build automation-first cloud systems

---

## 🧹 Cleanup (Important)

To avoid AWS charges after testing:

```
terraform destroy
```

Type:

```
yes
```

---

## 📚 Learning Outcomes

After completing this project, you understand:

- Terraform Auto Scaling Groups
- Launch Templates
- Variable-driven infrastructure scaling
- AI decision → IaC execution workflow
- AWS automation patterns
- DevOps infrastructure design basics

---

## 👩‍💻 Author

NandiniEllapu

