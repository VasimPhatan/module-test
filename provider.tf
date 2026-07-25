terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

   backend "s3" {  
    bucket       = "83s-remote-state-1"  
    key          = "vpc-test-state"  
    region       = "us-east-1"  
    encrypt      = true  
    use_lockfile = true  #S3 native locking
  }  
}

provider "aws" {
  region = "us-east-1" 
}