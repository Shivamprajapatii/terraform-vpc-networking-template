variable "vpc_cidr" {
  type = string
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "db_subnets" {
  type = list(string)
}

variable "azs_public" {
  type = list(string)
}

variable "azs_private" {
  type = list(string)
}

variable "azs_db" {
  type = list(string)
}
