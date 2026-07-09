data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
  owners = ["099720109477"] # Canonical
}

# --- 2 Public EC2 Instances (Bastion / Control Nodes) ---
resource "aws_instance" "public_ec2_1" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_1.id
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  key_name               = var.key_name

  tags = { Name = "Ansible-Public-1" }
}

resource "aws_instance" "public_ec2_2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public_2.id
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  key_name               = var.key_name

  tags = { Name = "Ansible-Public-2" }
}

# --- 2 Private EC2 Instances (Managed Nodes) ---
resource "aws_instance" "private_ec2_1" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_1.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = var.key_name
  tags                   = { Name = "Ansible-Private-1" }
}

resource "aws_instance" "private_ec2_2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.private_2.id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  key_name               = var.key_name
  tags                   = { Name = "Ansible-Private-2" }
}