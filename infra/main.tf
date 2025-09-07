
terraform {
  required_version = ">= 1.6.0"
  required_providers { aws = { source = "hashicorp/aws", version = "~> 5.0" } }
}
provider "aws" { region = var.region }
module "s3"     { source = "./modules/s3";      project = var.project }
module "ddb"    { source = "./modules/dynamodb"; project = var.project }
module "queue"  { source = "./modules/sqs";     project = var.project }
module "iam"    { source = "./modules/iam";     project = var.project }
module "lambda" { source = "./modules/lambda";  project = var.project, iam_role_arn = module.iam.lambda_role_arn, bucket_name = module.s3.bucket }
module "apigw"  { source = "./modules/apigw";   project = var.project, lambda_arn = module.lambda.lambda_arn }
module "cognito"{ source = "./modules/cognito"; project = var.project }
