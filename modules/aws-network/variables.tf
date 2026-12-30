variable "name" {
  description = "Resource name prefix"
  type        = string
}

variable "env" {
  description = "Environment name (e.g. dev, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnets" {
  description = "List of public subnets to create"
  type = list(object({
    name = string
    cidr = string
    az   = string
  }))
}

variable "ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH into instances"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}
