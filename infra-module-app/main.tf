#dev infrastructure

module "dev-infra" {
  source         = "./infra-app"
  env            = "dev"
  bucket_name    = "krishna70310-first"
  instance_count = 1
  instance_type  = "t2.micro"
  ami_id         = "ami-04f167a56786e4b09"
  hash_key       = "studentID"
  cidr_block     = var.cidr_blocks["dev"]
}

module "prod-infra" {
  source         = "./infra-app"
  env            = "prod"
  bucket_name    = "krishna70310-second"
  instance_count = 1
  instance_type  = "t2.micro"
  ami_id         = "ami-04f167a56786e4b09"
  hash_key       = "studentID"
  cidr_block     = var.cidr_blocks["prod"]
}

module "stg-infra" {
  source         = "./infra-app"
  env            = "stg"
  bucket_name    = "krishna70310-third"
  instance_count = 1
  instance_type  = "t2.micro"
  ami_id         = "ami-04f167a56786e4b09"
  hash_key       = "studentID"
  cidr_block     = var.cidr_blocks["stg"]
}
variable "cidr_blocks" {
  description = "CIDR blocks per environment"
  type        = map(string)
  default = {
    dev  = "172.31.1.0/24"
    stg  = "172.31.2.0/24"
    prod = "172.31.3.0/24"
  }
}
