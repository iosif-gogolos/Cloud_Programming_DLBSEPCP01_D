#!/usr/bin/env bash
set -euo pipefail
cd lambda
npm i
npm run build && npm run zip
cp lambda.zip ../infra/modules/lambda/lambda.zip
cd ../infra
terraform init
terraform apply -auto-approve
