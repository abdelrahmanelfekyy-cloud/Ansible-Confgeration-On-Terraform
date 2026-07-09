resource "aws_security_group" "public_sg" {
  name        = "public-ssh-sg"
  description = "Allow SSH traffic to public instances"
  vpc_id      = aws_vpc.vpc1.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # يمكنك استبداله بـ الـ IP بتاعك لزيادة الأمان
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "public-ssh-sg" }
}

resource "aws_security_group" "private_sg" {
  name        = "private-ssh-sg"
  description = "Allow SSH traffic from inside VPC"
  vpc_id      = aws_vpc.vpc1.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.vpc1.cidr_block] # يقبل فقط من أجهزة داخل الـ VPC1
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "private-ssh-sg" }
}