locals {
  environment = "prod"

  env_ports = {
    prod    = 443
    nonprod = 80
  }

  ingress_ports = [22, 80, 443]

  common_tags = {
    Owner = "Team"
  }
}
