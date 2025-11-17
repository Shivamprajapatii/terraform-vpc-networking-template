# Actual values for the variables.
aws_region = "ap-south-1"

vpc_cidr   = "10.0.0.0/16"

public_subnets = [
  "10.0.1.0/24", # prod-public-subnet-1a-1
  "10.0.2.0/24", # prod-public-subnet-1a-2
  "10.0.3.0/24", # prod-public-subnet-1a-3
  "10.0.4.0/24"  # prod-public-subnet-2a-1
]
azs_public = ["ap-south-2a", "ap-south-2a", "ap-south-2a", "ap-south-2a"]


private_subnets = [
  "10.0.10.0/24", # prod-private-subnet-1a-1
  "10.0.11.0/24", # prod-private-subnet-1a-2
  "10.0.12.0/24", # prod-private-subnet-1a-3
  "10.0.13.0/24", # prod-private-subnet-2a-1
  "10.0.14.0/24"  # prod-private-subnet-2a-2
]
azs_private = ["ap-south-2b", "ap-south-2b", "ap-south-2b", "ap-south-2b", "ap-south-2b"]


db_subnets = [
  "10.0.20.0/24", # prod-db-subnet-1c-1
  "10.0.21.0/24"  # prod-db-subnet-1c-2
]
azs_db = ["ap-south-2c", "ap-south-2c"]

