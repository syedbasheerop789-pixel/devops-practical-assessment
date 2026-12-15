resource "aws_security_group" "app_sg" {

  name        = "devops-assessment-sg"
  description = "Allow SSH and application traffic"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  ingress {
    description = "Application Port"
    from_port   = 3000
    to_port     = 3000
    protocol    = "tcp"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"

    cidr_blocks = [
      "0.0.0.0/0"
    ]
  }

  tags = {
    Name = "devops-assessment-sg"
  }
}


resource "aws_instance" "app_server" {

  ami = "ami-0c02fb55956c7d316"

  instance_type = "t3.micro"

  subnet_id = "subnet-0c2fdd5688956d62a"


  vpc_security_group_ids = [
    aws_security_group.app_sg.id
  ]


  associate_public_ip_address = true


  tags = {
    Name = "DevOps-Assessment-Server"
  }
}