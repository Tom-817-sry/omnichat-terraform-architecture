variable "repository_names" {
  description = "Shared repository names used by all environments."
  type        = set(string)
}

variable "consumer_principal_arns" {
  description = "Cross-account roles allowed to pull images from each repository."
  type        = list(string)

  validation {
    condition     = length(var.consumer_principal_arns) > 0
    error_message = "At least one consumer role principal is required."
  }
}

variable "tags" {
  description = "Additional resource tags."
  type        = map(string)
  default     = {}
}
