provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "./modules/networking"
  
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
  created_by  = local.iam_user_name
}

module "storage" {
  source = "./modules/storage"
  
  bucket_name = var.bucket_name
  created_by  = local.iam_user_name
}

module "compute" {
  source = "./modules/compute"
  
  vpc_id            = module.networking.vpc_id
  subnet_id         = module.networking.subnet_id
  security_group_id = module.networking.security_group_id
  s3_bucket_name    = module.storage.bucket_name
  key_name          = var.key_name
  created_by        = local.iam_user_name
}