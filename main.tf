# Your primary Terraform logic. This is where you call your modules.

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr        = var.vpc_cidr

  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  db_subnets      = var.db_subnets

  azs_public  = var.azs_public
  azs_private = var.azs_private
  azs_db      = var.azs_db
  
}


