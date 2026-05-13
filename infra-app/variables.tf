variable "env" {
  description = "This is environment for Infra"
  type = string
}

variable "bucket_name" {
  description = "This is the name of the S3 bucket for infra"
  type = string


}

variable "instance_count" {
  description = "Number of EC2 instances to create"
  type = number
  
}

variable "instance_type" {
  description = "Type of EC2 instance to create"
  type = string
  
}

variable "instance_ami_id" {
  description = "AMI ID for the EC2 instance"
  type = string
}

variable "hash_key" {
  description = "Hash key for DynamoDB table"
  type = string
}