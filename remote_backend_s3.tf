terraform {
  backend "s3" {
    bucket = "dev-proj-1-jenkins-rsb-654321"
    key    = "devops-project-1/jenkins/terraform.tfstate"
    region = "us-east-1"
  }
}