resource "aws_s3_bucket" "databricks_playground" {
  bucket = "databricks-playground-bucket-20251003"

  tags = {
    Name        = "databricks-playground-tf"
    Environment = "Dev"
  }
}