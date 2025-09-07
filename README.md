
# GDC-Sync — Phase 2 (PoC & Bereitstellung)

Dieses Paket enthält:
- **Phase 2 Slides**: `GDC-Sync_Phase2_Beamer_10slides.tex`
- **IaC (Terraform)**: `infra/` (S3, API Gateway, Lambda, DynamoDB, SQS, Cognito Platzhalter)
- **Lambda (Node 20, TypeScript)**: `lambda/` (Handler `/health`)
- **k6-Test**: `tests/k6_health.js`
- **Deploy-Skripte**: `deploy.sh` (Bash), `deploy.ps1` (PowerShell)

## Voraussetzungen

### AWS
- AWS Account + Credentials (Access Key/Secret oder SSO).  
  Setze `AWS_PROFILE`, `AWS_REGION=eu-central-1` (oder passe `infra/variables.tf` an).

### Tools
- **Terraform** ≥ 1.6
- **Node.js** ≥ 20 + **npm**
- **zip** (unter Windows ist es in PowerShell/Explorer vorhanden)
- **k6** (für den Mini-Lasttest)

### Installation der Tools

**macOS (Homebrew):**
```bash
brew install terraform node k6
```

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install -y unzip curl git
# Node (via NodeSource oder nvm), Beispiel:
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs
# Terraform (HashiCorp Repo)
curl -fsSL https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
sudo apt-get update && sudo apt-get install terraform
# k6
sudo apt-get install -y gnupg2
curl -s https://dl.k6.io/key.gpg | sudo gpg --dearmor -o /usr/share/keyrings/k6-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/k6-archive-keyring.gpg] https://dl.k6.io/deb stable main" | sudo tee /etc/apt/sources.list.d/k6.list
sudo apt-get update && sudo apt-get install -y k6
```

**Windows (PowerShell/Admin):**
1. Installiere **Chocolatey** (falls nicht vorhanden): https://chocolatey.org/install
2. Dann:
```powershell
choco install -y terraform nodejs-lts k6
```

> Alternativ: Node via https://nodejs.org, Terraform via https://terraform.io, k6 via https://k6.io.

## Bereitstellung (PoC)

### Schneller Weg (Bash: macOS/Linux/Git Bash)
```bash
./deploy.sh
```

### Schneller Weg (Windows PowerShell)
```powershell
.\deploy.ps1
```

### Manuell (alle OS)
1. **Lambda bauen & ins Terraform-Modul kopieren**
   - macOS/Linux:
     ```bash
     cd lambda
     npm i
     npm run build && npm run zip
     cp lambda.zip ../infra/modules/lambda/lambda.zip
     ```
   - Windows PowerShell:
     ```powershell
     cd lambda
     npm i
     npm run build; npm run zip
     Copy-Item -Force lambda.zip ../infra/modules/lambda/lambda.zip
     ```

2. **Infrastruktur provisionieren (dev)**
   ```bash
   cd ../infra
   terraform init
   terraform apply -auto-approve
   ```

3. **Health-Check & Mini-Loadtest**
   ```bash
   export API_URL=$(terraform output -raw api_url)   # PowerShell: $env:API_URL=(terraform output -raw api_url)
   k6 run ../tests/k6_health.js -e API_URL=$API_URL
   ```

**Wichtig:** Für Phase 2 reicht der **`/health`**-Endpoint als funktionierender Nachweis.  
In Phase 3 erweitern wir `/objects` & `/uploads` (Presign + Metadata).

## Struktur
```
infra/                 # Terraform Root + Module
lambda/                # Node 20 Lambda (TypeScript)
tests/k6_health.js     # Mini-Lasttest
deploy.sh | deploy.ps1 # Komfort-Skripte
```

## Aufräumen
```bash
cd infra
terraform destroy
```

## Hinweise
- **Cognito** ist als Platzhalter angelegt. JWT-Authorizer am API Gateway folgt in Phase 3.
- Kosten bleiben im PoC im Free/Low-Cost-Bereich. Lege Budget-Alerts im AWS Billing an.
- Logs & Metriken: CloudWatch (5xx, Latenz, Throttles).

## Lizenz
Interner Studien-PoC. Keine Gewähr.
