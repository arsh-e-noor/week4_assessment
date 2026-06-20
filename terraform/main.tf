terraform {

  required_version = ">= 1.0"

  required_providers {

    aws = {

      source  = "hashicorp/aws"

      version = "~> 5.0"

    }

  }

}

provider "aws" {

  region = var.aws_region

}

module "network" {

  source = "./modules/network"

  vpc_cidr = var.vpc_cidr

  subnet_cidr = var.subnet_cidr

}

module "ec2" {

  source = "./modules/ec2"

  vpc_id = module.network.vpc_id

  subnet_id = module.network.subnet_id

  ami_id = var.ami_id

  instance_type = var.instance_type

  key_name = var.key_name

}