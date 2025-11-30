# Hello World - AWS ECS Fargate

Node.js app running on AWS ECS Fargate with Terraform and GitHub Actions CI/CD.

## Architecture

- **App**: Node.js Express in Docker
- **Infra**: ECS Fargate, ALB, VPC (2 AZs)
- **CI/CD**: GitHub Actions → Docker Hub → ECS
- **Monitoring**: CloudWatch (logs, alarms, dashboard)

## Deploy

```bash
cd terraform
terraform init
terraform apply
```

## Local Dev

```bash
cd app
npm install
npm start
npm test
```

## Endpoints

- `/` - Hello World
- `/health` - Health check
- `/ready` - Readiness check
- `/metrics` - Metrics
