aws_region      = "us-east-1"
vpc_cidr        = "10.0.0.0/16"
instance_type   = "t2.micro"
key_name        = "key3"
public_key_path = "id_rsa.pub" # أو اسم المفتاح اللي نسخناه

availability_zones   = ["us-east-1a", "us-east-1b"]
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]

nat_gateway_name = "vpc1-nat-gw"
nat_eip_name     = "vpc1-nat-eip"