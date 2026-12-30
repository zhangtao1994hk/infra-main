variable "name" {
  description = "Instance name prefix"
  type        = string
}

variable "env" {
  description = "Environment name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "Optional AMI ID; defaults to latest Ubuntu 24.04 LTS if empty"
  type        = string
  default     = ""
}

variable "disk_size_gb" {
  description = "Root EBS volume size in GB"
  type        = number
  default     = 20
}

variable "subnet_id" {
  description = "Target subnet ID"
  type        = string
}

variable "security_group_ids" {
  description = "List of security group IDs"
  type        = list(string)
}

variable "assign_public_ip" {
  description = "Whether to associate a public IPv4 address"
  type        = bool
  default     = true
}

variable "key_name" {
  description = "Optional EC2 key pair name for SSH"
  type        = string
  default     = ""
}

variable "user_data" {
  description = "Optional cloud-init user data script"
  type        = string
  default     = ""
}

variable "tags" {
  description = "Additional EC2 tags"
  type        = map(string)
  default     = {}
}
