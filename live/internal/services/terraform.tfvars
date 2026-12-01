state_bucket = "omnichat-terraform-state-placeholder"
state_region = "ap-southeast-1"

services = {
  directory = {
    image_uri     = "444444444444.dkr.ecr.ap-southeast-1.amazonaws.com/directory:internal-placeholder"
    desired_count = 2
    cpu           = 512
    memory        = 1024
  }
}

app_security_group_ids = ["sg-00000000000000007"]

execution_role_arn = "arn:aws:iam::444444444444:role/internal-service-execution"
task_role_arn      = "arn:aws:iam::444444444444:role/internal-service-task"
