terraform {
  backend "s3" {
    bucket         = "murthys-terraform-state-bucket-for-practice"
    key            = "env/dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
    encrypt        = true
  }
}