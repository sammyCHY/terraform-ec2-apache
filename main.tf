module "security_group" {
  source = "./modules/security_group"

  name        = "apache-sg"
  description = "Security group for EC2 Apache server"
  vpc_id      = var.vpc_id

  tags = {
    Name = "apache-sg"
    Env  = "dev"
  }
}

module "ec2" {
  source = "./modules/ec2"

  security_group_id = module.security_group.security_group_id
  user_data         = file("${path.module}/apache_userdata.sh")

  ami_id             = "ami-0ecb62995f68bb549"
  instance_type      = "t2.micro"
  subnet_id          = "subnet-02f27f4fce203b190"
  security_group_ids = [module.security_group.security_group_id]
  key_name           = "baby"
  instance_name      = "terraform-ec2-instance"
}

