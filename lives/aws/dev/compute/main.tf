data "terraform_remote_state" "network" {
  backend = "s3"

  config = {
    bucket = "zhangtao-tf-state-aws"
    key    = "infra-main/lives/aws/dev/network/terraform.tfstate"
    region = "ap-southeast-2"
  }
}

module "base_server" {
  source = "../../../../modules/aws-compute"

  name               = "base-server"
  env                = "dev"
  instance_type      = "t3.micro"
  disk_size_gb       = 20
  subnet_id          = data.terraform_remote_state.network.outputs.subnet_ids["subnet-a"]
  security_group_ids = [data.terraform_remote_state.network.outputs.base_security_group_id]
  assign_public_ip   = true

  tags = {
    ManagedBy = "terraform"
    Role      = "base-server"
  }
}

output "instance_id" {
  value = module.base_server.instance_id
}

output "public_ip" {
  value = module.base_server.public_ip
}

output "private_ip" {
  value = module.base_server.private_ip
}
