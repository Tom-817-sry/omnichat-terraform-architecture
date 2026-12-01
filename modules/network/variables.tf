variable "name" {
  description = "Name prefix for the VPC."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR range for the VPC."
  type        = string
}

variable "availability_zones" {
  description = "Availability zones used by public and private subnets."
  type        = list(string)
}

variable "public_subnet_cidrs" {
  description = "Public subnet CIDRs, positionally aligned with availability_zones."
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "Private subnet CIDRs, positionally aligned with availability_zones."
  type        = list(string)
}

variable "nat_gateway_azs" {
  description = "Availability zones that receive a NAT Gateway. Use one AZ in dev and staging, all AZs in prod."
  type        = list(string)

  validation {
    condition     = length(var.nat_gateway_azs) > 0
    error_message = "At least one NAT Gateway availability zone is required."
  }
}

variable "tags" {
  description = "Additional tags applied to network resources."
  type        = map(string)
  default     = {}
}
