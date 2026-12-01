aws_region   = "ap-southeast-1"
state_region = "ap-southeast-1"
state_bucket = "omnichat-terraform-state-placeholder"
environment  = "dev"
app_name     = "omnichat"

# Replace these placeholders with values from the dev account bootstrap.
terraform_role_arn = "arn:aws:iam::111111111111:role/terraform-dev"
execution_role_arn = "arn:aws:iam::111111111111:role/omnichat-dev-execution"
task_role_arn      = "arn:aws:iam::111111111111:role/omnichat-dev-task"

# Internal ECR account ID is 444444444444 in this example.
image_uri = "444444444444.dkr.ecr.ap-southeast-1.amazonaws.com/omnichat:dev-placeholder"

desired_count = 1
min_capacity  = 1
max_capacity  = 1
task_cpu      = 256
task_memory   = 512

app_security_group_ids = ["sg-00000000000000001"]

# A shared dev ALB can provide this listener when one is introduced.
alb_listener_arn = null
