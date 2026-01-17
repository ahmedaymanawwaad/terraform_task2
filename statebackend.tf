terraform {
  backend "s3" {
    bucket         = "terraform-nti-task2"
    key            = "envs/dev/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-day2"
    encrypt        = true
  }
}
