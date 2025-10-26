provider "aws" {
  region = "us-east-1"
}

resource "aws_key_pair" "demo_key" {
  key_name   = "demo-key"
  public_key = file("~/.ssh/id_rsa.pub")
}

resource "aws_instance" "web" {
  ami           = "ami-07860a2d7eb515d9a"  # Amazon Linux 2
  instance_type = "t2.micro"
  key_name      = aws_key_pair.demo_key.key_name

  tags = {
    Name = "TerraformDemo"
  }
}

output "instance_ip" {
  value = aws_instance.web.public_ip
}
