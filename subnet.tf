resource "aws_subnet" "main" {
  count      = length(aws_vpc.vpc_count)
  vpc_id     = aws_vpc.vpc_count[count.index].id
  cidr_block = "10.${count.index + 1}.1.0/24"

  tags = {
    Name = "Main-${count.index + 1}"
  }
}

output "aws_subnet" {
  value = "aws_subnet.main[*].id"

}