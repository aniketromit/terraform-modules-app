#DEV Infra

module "dev-infra" {
  source = "./infra-app"

  env = "dev"
  bucket_name = "infra-app-bucket"
  instance_count = 1
  instance_type = "t3.micro"
  instance_ami_id = "ami-0d559ec187243b245" #ubuntu
  hash_key = "StudentID"
  
}

module "prod-infra" {
  source = "./infra-app"

  env = "prod"
  bucket_name = "infra-app-bucket"
  instance_count = 2
  instance_type = "t3.small"
  instance_ami_id = "ami-0d559ec187243b245" #ubuntu
  hash_key = "studentID"
}

module "stg-infra" {
  source = "./infra-app"

  env = "stg"
  bucket_name = "infra-app-bucket"
  instance_count = 1
  instance_type = "t3.micro"
  instance_ami_id = "ami-0d559ec187243b245" #ubuntu
  hash_key = "studentID"
}