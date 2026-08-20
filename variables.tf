variable "aws_region" {
  description = "Value of the AWS region to be used."
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "Value of the VPC Network Address to be used."
  type        = string
  default     = "172.25.0.0/16"
}