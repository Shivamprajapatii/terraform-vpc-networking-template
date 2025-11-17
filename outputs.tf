# If you want to show some useful values after apply.

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnet_ids
}

output "private_subnets" {
  value = module.vpc.private_subnet_ids
}

output "db_subnets" {
  value = module.vpc.db_subnet_ids
}
