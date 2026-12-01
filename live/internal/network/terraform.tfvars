vpc_cidr = "10.40.0.0/16"

availability_zones = [
  "ap-southeast-1a",
  "ap-southeast-1b",
]

public_subnet_cidrs = [
  "10.40.10.0/24",
  "10.40.11.0/24",
]

private_subnet_cidrs = [
  "10.40.20.0/24",
  "10.40.21.0/24",
]

# The internal account is a shared service plane and does not need HA NAT for
# this small pseudocode design.
nat_gateway_azs = ["ap-southeast-1a"]
