
resource "aws_instance" "example" {
  ami = "ami-07ff62358b87c7116"

  instance_type          = "t3.micro"
  subnet_id              = element(aws_subnet.main[*].id, 0)
  vpc_security_group_ids = [aws_security_group.allow_tls.id]

  tags = {
    Name = "tf-example"
  }
}