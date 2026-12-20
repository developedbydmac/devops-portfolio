# DevelopedByDMac: DevOps Portfolio

My personal portfolio site, and the infrastructure behind it, built the way I'd run production.
The arcade look gets you in the door. **Recruiter mode** gives you the plain resume. The repo is the proof.

## Architecture

```
 GitHub push ──► GitHub Actions ──(OIDC, no stored keys)──► AWS
                   │  unit tests (pytest)
                   │  smoke tests (Playwright)      ┌───────────────┐
                   │  terraform plan / apply  ────► │ Route 53 DNS  │
                   │  s3 sync + cache clear         │ ACM (HTTPS)   │
                   │  live tests + Lighthouse       │ CloudFront ───┼──► private S3 bucket (site)
                   ▼                                │ HTTP API ─────┼──► Lambda (Python) ──► DynamoDB
               status.json (live score bar)         │ CloudWatch + Route 53 health check ──► SNS alerts
                                                    └───────────────┘
```

## What's in here

| Folder | What it is |
|--------|-----------|
| `site/` | The arcade portfolio with recruiter mode (what gets deployed) |
| `sites/` | My D Mac Solutions business and profile pages (deploy later with the same module) |
| `infra/bootstrap/` | One-time setup: Terraform state bucket and the GitHub OIDC role |
| `infra/modules/static-site/` | S3 + CloudFront + HTTPS + DNS + security headers |
| `infra/modules/visitor-api/` | DynamoDB + Python Lambda + HTTP API for the visitor counter |
| `infra/envs/prod/` | The live environment, plus monitoring and a budget alarm |
| `api/` | Visitor counter code and its unit tests |
| `tests/smoke/` | Playwright tests for both modes |
| `.github/workflows/` | PR checks and the deploy pipeline |
| `docs/` | Runbook and my explain-it checks |

## Quality gates

Nothing ships unless these pass:
- Terraform format, lint and security scan
- Python unit tests
- Playwright smoke tests before and after deploy
- Lighthouse and broken-link checks on the live site

## Build plan (Jan 31 to Feb 14, 2027)

Each day is done only when I pass its [explain-it check](docs/explain-it.md): rewrite that day's files in my own words, then answer its questions from memory.

- [ ] **Sun Feb 141:** buy domain, MFA and budget alarm on AWS, Route 53 hosted zone · explain-it check
- [ ] **Tue Feb 2:** run `infra/bootstrap`, fill in `backend.tf` · explain-it check
- [ ] **Thu Feb 4:** `terraform apply` in `infra/envs/prod`, site live over HTTPS · explain-it check
- [ ] **Mon Feb 8:** add repo variable `AWS_DEPLOY_ROLE_ARN` and secret `PROD_TFVARS`, first green deploy, tighten the deploy role · explain-it check
- [ ] **Tue Feb 9:** turn on the `api` module, add the visitor counter to the page · explain-it check
- [ ] **Thu Feb 11:** all tests gating, Lighthouse scores recorded · explain-it check
- [ ] **Fri Feb 12:** alarms and alerts confirmed, live score bar reads `status.json` · explain-it check
- [ ] **Sat Feb 13:** finish README, diagram, runbook, cost breakdown, project cards for PayFlow, the AI infra lab and HoopTapes · explain-it check
- [ ] **Sun Feb 14:** blog post and LinkedIn post, link on resume · explain-it check

## How I used AI

AI drafted the starter scaffolding. I made the design decisions, rewrote each piece, and passed an [explain-it check](docs/explain-it.md) on every part before calling it done.

## First-time setup

```bash
# 1. One-time bootstrap (your own AWS credentials)
cd infra/bootstrap
terraform init
terraform apply -var="state_bucket_name=<unique-name>"

# 2. Put the bucket name in infra/envs/prod/backend.tf, then
cd ../envs/prod
cp terraform.tfvars.example terraform.tfvars   # fill in
terraform init
terraform apply
```

In GitHub: Settings > Secrets and variables > Actions
- Variable `AWS_DEPLOY_ROLE_ARN` = the `deploy_role_arn` output from bootstrap
- Secret `PROD_TFVARS` = the contents of your `terraform.tfvars`

## Run the tests locally

```bash
pip install -r api/requirements-dev.txt && pytest api/tests -q
npm install && npx playwright install chromium && npm run test:smoke
```

## Cost

Mostly the domain and the Route 53 hosted zone. S3, CloudFront, Lambda and DynamoDB stay at or near free at portfolio traffic. A $10 monthly budget alarm is built in. Real numbers go here after the first month.

---
Daquan McDaniel · [LinkedIn](https://www.linkedin.com/in/daquanmcdaniel) · [GitHub](https://github.com/developedbydmac)
