variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "terraform-challenge"
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.1.0/24"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "allowed_ssh_cidr" {
  description = "CIDR blocks allowed to connect over SSH. The default allows only the VPC."
  type        = list(string)
  default     = ["10.0.0.0/16"]

  validation {
    condition     = !contains(var.allowed_ssh_cidr, "0.0.0.0/0")
    error_message = "SSH must not be open to the whole internet. Use your own IP address, such as 203.0.113.5/32."
  }
}
