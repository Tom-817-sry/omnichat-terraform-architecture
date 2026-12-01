vpc_cidr = "10.20.0.0/16"

availability_zones = [
  "ap-southeast-1a",
  "ap-southeast-1b",
]

public_subnet_cidrs = [
  "10.20.10.0/24",
  "10.20.11.0/24",
]

private_subnet_cidrs = [
  "10.20.20.0/24",
  "10.20.21.0/24",
]

nat_gateway_azs = ["ap-southeast-1a"]
