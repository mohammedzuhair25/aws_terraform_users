
#terraform {
#  backend "s3" {
#    bucket         = "s3-remote-state-terraform-example"
#    key            = "project-sapphire/terraform.tfstate"
#    region         = "me-central-1"
#    encrypt        = true
#    dynamodb_table = "terraform-locks"
 ## }
#}