resource "aws_vpc" "vpc_count" {
  count            = 2
  cidr_block       = "10.${count.index + 1}.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "main-${count.index + 1}"
  }
}