# Terraform Basics

My solution to the TechLearn Center Terraform challenge: defining a small AWS network and web server as code.

**What I wrote:** the six `.tf` files.
**What TechLearn Center provided:** the grading scripts, dashboard, LocalStack setup and [challenge instructions](CHALLENGE.md).

## What it creates

```mermaid
flowchart LR
    Internet --> IGW[Internet gateway]
    subgraph VPC [VPC 10.0.0.0/16]
        subgraph Subnet [Public subnet 10.0.1.0/24]
            SG[Security group] --> EC2[EC2 web server]
        end
    end
    IGW --> SG
```

| File | Contents |
| --- | --- |
| [`main.tf`](main.tf) | AWS provider and default tags |
| [`vpc.tf`](vpc.tf) | VPC, public subnet, internet gateway and routes |
| [`security.tf`](security.tf) | Firewall rules for SSH, HTTP and HTTPS |
| [`ec2.tf`](ec2.tf) | Amazon Linux 2023 server running Apache |
| [`variables.tf`](variables.tf) | Settings you can change |
| [`outputs.tf`](outputs.tf) | Resource IDs and the website address |

## Security choices

- **SSH isn't open to the internet.** The default allows only addresses inside the VPC, and Terraform rejects `0.0.0.0/0`.
- **Instance metadata needs a session token** (IMDSv2), which helps protect credentials from being stolen through the web server.
- **The server's disk is encrypted.**

The site uses plain HTTP. Port 443 is open because the challenge requires it, but nothing uses it yet. A real deployment would add a certificate and serve HTTPS.

## Check it without an AWS account

You need Terraform 1.0 or later.

```bash
git clone https://github.com/ArhinStein/terraform-basics.git
cd terraform-basics
terraform init -backend=false
terraform fmt -check
terraform validate
python run.py
```

The [challenge instructions](CHALLENGE.md) explain how to simulate AWS with LocalStack.

## Deploy it to AWS

This creates real resources that can cost money. You need AWS credentials set up on your computer.

```bash
terraform init
terraform plan
terraform apply
```

Open the `website_url` output in your browser. The server can take a few minutes to set up. When you're finished, remove everything:

```bash
terraform destroy
```
