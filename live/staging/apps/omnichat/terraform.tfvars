state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

image_uri = "444444444444.dkr.ecr.ap-southeast-1.amazonaws.com/omnichat:staging-placeholder"

desired_count = 2
min_capacity  = 2
max_capacity  = 2
task_cpu      = 512
task_memory   = 1024

app_security_group_ids = ["sg-00000000000000005"]

execution_role_arn = "arn:aws:iam::333333333333:role/omnichat-staging-execution"
task_role_arn      = "arn:aws:iam::333333333333:role/omnichat-staging-task"
