# RMF Infrastructure

Terraform configurations for deploying RMF system to AWS.

## Architecture

- **VPC**: Custom VPC with public and private subnets across 2 AZs
- **RDS**: PostgreSQL database in private subnets
- **ECS**: Fargate cluster for containerized services
- **ALB**: Application Load Balancer for traffic distribution
- **S3**: Storage for Terraform state and application data
- **DynamoDB**: State locking for Terraform

## Prerequisites

- AWS CLI configured
- Terraform >= 1.0
- Appropriate AWS credentials with necessary permissions

## Usage

### Initialize Terraform

```bash
cd terraform
terraform init
```

### Plan Infrastructure

```bash
terraform plan -var="environment=dev"
```

### Apply Infrastructure

```bash
terraform apply -var="environment=dev"
```

### Destroy Infrastructure

```bash
terraform destroy -var="environment=dev"
```

## Environments

- **dev**: Development environment (minimal resources)
- **staging**: Staging environment (production-like)
- **prod**: Production environment (HA, encrypted, backups)

## Security

- All data encrypted at rest
- Security groups with least privilege
- Private subnets for data layer
- Secrets managed via AWS Secrets Manager
