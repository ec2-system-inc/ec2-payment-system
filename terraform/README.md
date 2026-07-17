# Terraform

현재 프로젝트의 GitHub Actions blue/green 배포에 필요한 AWS 리소스를 생성합니다.

사용하는 기존 리소스:

- ECR repository
- GitHub Actions OIDC deploy role

생성 리소스:

- EC2 instance with Docker, SSM Agent, ECR pull permission
- ALB
- Blue target group: `8081`
- Green target group: `8082`
- GitHub Actions deploy policy attachment

## 사용 방법

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

적용 후 GitHub Actions Variables에 `terraform output github_actions_variables` 값을 등록합니다.

GitHub Actions의 `role-to-assume` 값은 아래 output으로 교체합니다.

```bash
terraform output -raw github_actions_role_arn
```

## 운영 환경값 설정

Terraform은 비밀번호, JWT, PortOne secret을 state에 저장하지 않습니다.
EC2 생성 후 `/opt/ec2-payment/env/.env`의 `CHANGE_ME` 값을 SSM Session Manager 또는 SSH로 수정합니다.

```bash
aws ssm start-session --target "$(terraform output -raw ec2_instance_id)"
sudo vi /opt/ec2-payment/env/.env
```
