# --- Public Instances IPs ---
output "public_instance_1_ip" {
  description = "The Public IP of the first public EC2 instance (Bastion/Control Node)"
  value       = aws_instance.public_ec2_1.public_ip
}

output "public_instance_2_ip" {
  description = "The Public IP of the second public EC2 instance"
  value       = aws_instance.public_ec2_2.public_ip
}

# --- Private Instances IPs ---
output "private_instance_1_ip" {
  description = "The Private IP of the first private EC2 instance"
  value       = aws_instance.private_ec2_1.private_ip
}

output "private_instance_2_ip" {
  description = "The Private IP of the second private EC2 instance"
  value       = aws_instance.private_ec2_2.private_ip
}

# --- NAT Gateway Elastic IP ---
output "nat_gateway_public_ip" {
  description = "The Static Public IP (Elastic IP) used by the NAT Gateway"
  value       = aws_eip.nat_eip.public_ip
}