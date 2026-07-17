variable "project_name" {
  description = "Name prefix for AWS resources."
  type        = string
  default     = "ec2-payment"
}

variable "environment" {
  description = "Deployment environment name."
  type        = string
  default     = "develop"
}

variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "ap-northeast-2"
}

variable "vpc_id" {
  description = "VPC where ALB and EC2 are created."
  type        = string
  default     = "vpc-0674739637cf87f35"
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ALB and EC2."
  type        = list(string)
  default = [
    "subnet-055273ee0bbc7d416",
    "subnet-0f1d454a4b2e75a9d",
    "subnet-0c1d857484412c342",
    "subnet-086ff45714081c301"
  ]
}

variable "ami_id" {
  description = "Amazon Linux 2023 ARM64 AMI ID."
  type        = string
  default     = "ami-03dfdea4cb3d85628"
}

variable "instance_type" {
  description = "EC2 instance type. Use ARM64 because CI builds linux/arm64 images."
  type        = string
  default     = "t4g.small"
}

variable "key_name" {
  description = "Existing EC2 key pair name."
  type        = string
  default     = "ec2-key"
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH into EC2."
  type        = list(string)
  default     = []
}

variable "allowed_http_cidr_blocks" {
  description = "CIDR blocks allowed to access the ALB."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "certificate_arn" {
  description = "Optional ACM certificate ARN. If set, Terraform creates HTTPS listener and redirects HTTP to HTTPS."
  type        = string
  default     = ""
}

variable "ecr_repository_name" {
  description = "ECR repository name used by GitHub Actions."
  type        = string
  default     = "ec2-payment-system"
}

variable "health_check_path" {
  description = "Application health check path."
  type        = string
  default     = "/health"
}
