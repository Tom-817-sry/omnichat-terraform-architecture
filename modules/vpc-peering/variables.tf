variable "name" {
  description = "Peering name."
  type        = string
}

variable "requester_vpc_id" {
  description = "VPC ID in the account running this composition."
  type        = string
}

variable "accepter_vpc_id" {
  description = "VPC ID in the peer account."
  type        = string
}

variable "accepter_account_id" {
  description = "Peer AWS account ID."
  type        = string
}

variable "accepter_region" {
  description = "Peer AWS region."
  type        = string
}

variable "requester_cidr" {
  description = "Requester VPC CIDR."
  type        = string
}

variable "accepter_cidr" {
  description = "Accepter VPC CIDR."
  type        = string
}

variable "requester_route_table_ids" {
  description = "Requester route tables that need a route to the peer VPC."
  type        = set(string)
}

variable "accepter_route_table_ids" {
  description = "Accepter route tables that need a route to the requester VPC."
  type        = set(string)
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
