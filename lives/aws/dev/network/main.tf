module "network" {
  source = "../../../../modules/aws-network"

  name     = "main"
  env      = "dev"
  vpc_cidr = "10.10.0.0/16"

  subnets = [
    {
      name = "subnet-a"
      cidr = "10.10.1.0/24"
      az   = "ap-southeast-2a"
    },
    {
      name = "subnet-b"
      cidr = "10.10.2.0/24"
      az   = "ap-southeast-2b"
    }
  ]

  ssh_cidr_blocks = ["0.0.0.0/0"] # 生产环境建议限制为固定出口 IP
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

output "base_security_group_id" {
  value = module.network.base_security_group_id
}
