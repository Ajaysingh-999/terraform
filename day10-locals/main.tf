locals {
  bucket = "wertyujizxcfvgh"
  region = "us-east-1"
  env    = "dev"
}

provider "aws" {
  profile = local.env
  region  = local.region
}

resource "aws_s3_bucket" "name" {
  bucket = local.bucket
  region = local.region
}