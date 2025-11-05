variable "env" {
 description = "This is the environment for my infra"
 type = string 
}

variable "bucket_name" {
  description = "This is the bucket_name for my infra"
  type = string
}

variable "instance_count" {
  description = "This is the instance_count for my infra"
  type = number
}

variable "instance_type" {
  description = "This is the instance_type for my infra"
  type = string
}

variable "ami_id" {
  description = "This is the ami_id for my infra"
  type = string
}

variable "hash_key" {
  description = "This is the hash_key for my infra"
  type = string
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

variable "cidr_block" {
  description = "CIDR block to be used in subnet creation"
  type        = string
}
