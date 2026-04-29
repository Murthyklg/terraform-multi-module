module "vpc" {
  source = "./modules/vpc/"

  name                = "myvpc"
  cidr_block          = "10.0.0.0/16"
  subnet1_cidr        = "10.0.0.0/24"
  subnet2_cidr        = "10.0.1.0/24"
  availability_zone1   = "ap-south-1a"
  availability_zone2  = "ap-south-1b"
  
}
module "ec2" {
  source = "./modules/ec2/"

  ami_id         = var.ami_id
  instance_type  = var.instance_type
  key_name       = var.key_name
  subnet_ids     = module.vpc.subnet_ids
  instance_count = 2
  
 
  region         = var.aws_region
}
module "alb" {
  source = "./modules/alb"

  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.subnet_ids
  instance_ids = module.ec2.instance_ids
}