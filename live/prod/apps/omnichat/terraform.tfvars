state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

# Use an approved immutable image digest, not a mutable tag, in production.
image_uri = "444444444444.dkr.ecr.ap-southeast-1.amazonaws.com/omnichat@sha256:PLACEHOLDER_DIGEST"

desired_count = 4
min_capacity  = 4
max_capacity  = 20
task_cpu      = 1024
task_memory   = 2048

app_security_group_ids = ["sg-00000000000000006"]

execution_role_arn = "arn:aws:iam::222222222222:role/omnichat-prod-execution"
task_role_arn      = "arn:aws:iam::222222222222:role/omnichat-prod-task"
