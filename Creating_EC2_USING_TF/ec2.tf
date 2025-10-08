resource "aws_instance" "tf_ec2_instance" {

   ami = "ami-0f9708d1cd2cfee41"
   instance_type = "t3.micro"
  associate_public_ip_address = true
  key_name                    = "demo_key_pair"
  vpc_security_group_ids      = [aws_security_group.ssh_access.id]
  tags = {
    Name   = "tf_ec2_instance"
    Server = "Linux Server"
  }
  # depends_on = [ aws_s3_bucket.tf_s3_bucket ]
}

resource "aws_security_group" "ssh_access" {

  name        = "ssh_access"
  description = "Allow SSH from my IP"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


output "instance_public_ip" {
  value = aws_instance.tf_ec2_instance.public_ip
}

output "ssh_access" {
  value = "ssh -i ~/.ssh/demo_key_pair.pem ec2-user@${aws_instance.tf_ec2_instance.public_ip}"
}
