variable "aws_region" {
  type        = string
  description = "AWS region to deploy resources"
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the main VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR blocks for the private subnets"
}

variable "availability_zones" {
  type        = list(string)
  description = "Availability zones for the subnets"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type for both public and private nodes"
}

variable "key_name" {
  type        = string
  description = "Name of the AWS key pair"
}

variable "public_key_path" {
  type        = string
  description = "Local path to the SSH public key"
}

# --- المتغيرات الجديدة الخاصة بالـ NAT ---
variable "nat_gateway_name" {
  type        = string
  default     = "vpc1-nat-gw"
  description = "Name tag for the NAT Gateway"
}

variable "nat_eip_name" {
  type        = string
  default     = "vpc1-nat-eip"
  description = "Name tag for the NAT Elastic IP"
}