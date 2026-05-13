resource "aws_s3_bucket" "remote_s3" {
bucket = "${var.env}-${var.bucket_name}-ani"


  tags = {
    Name        = "${var.env}-${var.bucket_name}-ani"
    Environment = var.env
  }
}