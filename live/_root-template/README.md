# Standard live-root contract

This directory is a scaffold for every independently planned Terraform root.

Before initialising a real stack:

1. Copy `versions.tf` and `providers.tf` into the leaf root.
2. Add the leaf-specific `variables.tf` and `terraform.tfvars`.
3. Add the leaf-specific `backend.hcl`.
4. Initialise with `terraform init -backend-config=backend.hcl`.
5. Use a short-lived, least-privilege role in CI.

The template deliberately does not contain a state file, production account ID, credential, or generated password.
