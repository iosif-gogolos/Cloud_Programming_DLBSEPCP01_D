Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Push-Location lambda
npm i
npm run build; npm run zip
Copy-Item -Force lambda.zip ../infra/modules/lambda/lambda.zip
Pop-Location
Push-Location infra
terraform init
terraform apply -auto-approve
Pop-Location
