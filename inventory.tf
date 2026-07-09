resource "local_file" "ansible_inventory" {
  filename = "${path.module}/ansible/hosts.ini"

  content = <<EOF
[public]

${aws_instance.public_ec2_1.public_ip}
${aws_instance.public_ec2_2.public_ip}

[public:vars]
ansible_user=ubuntu
ansible_ssh_private_key_file=../key3.pem
EOF
}