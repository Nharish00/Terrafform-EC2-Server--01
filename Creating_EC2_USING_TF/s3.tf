
resource "aws_s3_bucket" "tf_s3_bucket" {
  bucket = "myfirstbuket818"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_object" "tf_s3_object" {
 for_each = fileset("/Users/chamak/Desktop/Terraform/Ceating_EC2_USING_TF/images", "**")
    
  bucket = aws_s3_bucket.tf_s3_bucket.id
  key    = "images/${each.key}"  # path in S3
  source = "/Users/chamak/Desktop/Terraform/Ceating_EC2_USING_TF/images/${each.key}"  # path on local machine
}

resource "aws_s3_bucket_public_access_block" "tf_s3_acl" {
  bucket = aws_s3_bucket.tf_s3_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

