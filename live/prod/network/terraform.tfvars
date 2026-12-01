vpc_cidr = "10.30.0.0/16"

availability_zones = [
  "ap-southeast-1a",
  "ap-southeast-1b",
]

public_subnet_cidrs = [
  "10.30.10.0/24",
  "10.30.11.0/24",
]

private_subnet_cidrs = [
  "10.30.20.0/24",
  "10.30.21.0/24",
]

# One NAT Gateway per AZ. Each private subnet keeps its local NAT path.
nat_gateway_azs = [
  "ap-southeast-1a",
  "ap-southeast-1b",
]
