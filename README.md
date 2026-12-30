# The Sound Vault — CloudOps Foundation

[![Terraform CI](https://github.com/NathanAmpofo04/CloudOps/actions/workflows/terraform.yml/badge.svg)](https://github.com/NathanAmpofo04/CloudOps/actions/workflows/terraform.yml)

**Live Demo (Edge Hosted at $0):** https://cloudops.nathan-ampofo04.workers.dev

An Infrastructure-as-Code (IaC) and CI/CD foundation project for **The Sound Vault**, a media and culture hub designed with security-by-default AWS architecture and deployed under a strict **$0 budget**.

---

## Architecture & FinOps Decision

* **Production Blueprint (`infra/`):** Provisioned in Terraform for AWS (`us-east-1`), using a private S3 bucket (`sound-vault-gn-04`) with Public Access Block enabled, a CloudFront distribution using **Origin Access Control (OAC)** with `sigv4` signing, a least-privilege IAM bucket policy scoped with `AWS:SourceArn`, and `budget.tf` cost alerts.
* **Why Hosting Is Decoupled ($0 Strategy):** After the AWS Free Plan credits expired, upgrading to a Paid Plan was intentionally avoided to keep personal spending strictly at **$0**. Instead of abandoning the AWS architecture:
  * **Infrastructure (CI):** Every push to `infra/` triggers a GitHub Actions workflow (`.github/workflows/terraform.yml`) that runs `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate` offline.
  * **Frontend (CD):** The `frontend/` directory is connected to Cloudflare for automated edge deployments on every push to `main`.

---

## Repository Structure

```text
CloudOps/
├── .github/
│   └── workflows/
│       └── terraform.yml   # Automated offline Terraform CI (fmt, init, validate)
├── backend/                # Reserved for future serverless backend expansion
├── frontend/
│   └── index.html          # Static entry point auto-deployed to Cloudflare
├── infra/
│   ├── budget.tf           # AWS Budgets cost-alert configuration
│   ├── cloudfront.tf       # CloudFront distribution + OAC (sigv4, GET/HEAD)
│   ├── outputs.tf          # Stack outputs (CloudFront domain, S3 details)
│   ├── providers.tf        # AWS provider pinned to us-east-1
│   └── s3.tf               # Private S3 bucket, public access block, IAM policy
├── .gitignore
└── README.md
