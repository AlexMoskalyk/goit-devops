# lesson-5 — Terraform AWS (S3 backend, VPC, ECR)

## Структура

- `backend.tf` — конфіг бекенду (S3 + DynamoDB). **Спочатку закоментований.**
- `main.tf` — підключення модулів і змінні.
- `outputs.tf` — агреговані вихідні дані.
- `modules/s3-backend` — S3 (версіонування, шифрування) + DynamoDB для локів.
- `modules/vpc` — VPC, 3 public + 3 private, IGW, NAT, маршрути.
- `modules/ecr` — репозиторій ECR з scan-on-push.

## Попередні вимоги

- `aws configure` (або змінні оточення `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, `AWS_REGION`).
- Terraform >= 1.5

## Кроки запуску (через "куряче яйце" бекенду)

1. **Локальний стейт спочатку**:

   - Переконайся, що в `backend.tf` бекенд закоментований.
   - `terraform init`
   - `terraform apply -target=module.s3_backend -auto-approve` — створює S3 + DynamoDB.

2. **Увімкнути S3 backend**:

   - Розкоментуй блок `backend "s3"` у `backend.tf` і підстав `bucket`.
   - `terraform init -migrate-state`

3. **Створити всю інфраструктуру**:

   - `terraform plan`
   - `terraform apply`

4. **Знищити**:
   - `terraform destroy`
   - За потреби вручну видали S3 bucket (порожній) і DynamoDB.

## Змінні за замовчуванням (див. main.tf)

- Регіон: `us-west-2`
- VPC CIDR: `10.0.0.0/16`
- Public: `10.0.1.0/24, 10.0.2.0/24, 10.0.3.0/24`
- Private: `10.0.4.0/24, 10.0.5.0/24, 10.0.6.0/24`

> Примітка: У модулі VPC використовується **один** NAT Gateway (дешевший варіант). Якщо потрібно по NAT на AZ — розширюй модуль.

## Корисні команди

```bash
terraform fmt -recursive
terraform validate
terraform output
```
