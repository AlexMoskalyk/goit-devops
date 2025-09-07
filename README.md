# Project Infrastructure (Terraform + Helm + Argo CD + Jenkins + RDS)

## 📌 Опис

Цей проєкт реалізує інфраструктуру для Django-застосунку на AWS із використанням:

- **Terraform** — для створення ресурсів AWS (VPC, S3, DynamoDB, ECR, EKS, RDS, Jenkins, Argo CD).
- **Helm** — для деплойменту застосунку у Kubernetes.
- **Jenkins** — CI: збірка Docker-образу, пуш у ECR, оновлення Helm chart.
- **Argo CD** — CD: GitOps-підхід для синхронізації Helm-чартів у кластері.
- **RDS (універсальний модуль)** — піднімає або Aurora Cluster, або класичну RDS інстансу.

---

## 📂 Структура репозиторію

Project/
├── backend.tf # бекенд для Terraform state (S3 + DynamoDB)
├── main.tf # підключення всіх модулів
├── outputs.tf # виводи (ECR, EKS, RDS, Jenkins, Argo CD)
├── Jenkinsfile # pipeline для Jenkins
│
├── modules/
│ ├── s3-backend/ # модуль S3 + DynamoDB
│ ├── vpc/ # модуль VPC
│ ├── ecr/ # модуль ECR
│ ├── eks/ # модуль EKS
│ ├── rds/ # універсальний модуль RDS (Aurora/RDS)
│ ├── jenkins/ # модуль для встановлення Jenkins через Helm
│ └── argo_cd/ # модуль для встановлення Argo CD через Helm
│ └── charts/ # bootstrap chart для Argo Application
│
└── charts/
└── django-app/ # Helm-чарт для Django (Deployment, Service, ConfigMap, HPA)

---

## 🚀 Як розгорнути інфраструктуру

### 1. Ініціалізація Terraform

```bash
terraform init
terraform plan
terraform apply
```

# Terraform Module: RDS (Aurora / Standard RDS)

## 📌 Опис

Цей модуль створює **Amazon RDS** у двох режимах:

- `use_aurora = true` → **Aurora Cluster** з одним writer;
- `use_aurora = false` → **звичайна RDS instance**.

Модуль також автоматично створює:

- **DB Subnet Group**
- **Security Group** (з опціональними ingress правилами)
- **Parameter Group** (базові параметри: `max_connections`, `log_statement`, `work_mem`)

---

## 🚀 Приклад використання

```hcl
module "rds" {
  source  = "./modules/rds"

  name           = "project-db"
  use_aurora     = true                   # true = Aurora, false = RDS
  engine         = "aurora-postgresql"
  engine_version = "14.6"
  instance_class = "db.r6g.large"

  username       = "admin"
  password       = "SuperSecret123!"

  subnet_ids     = module.vpc.private_subnet_ids
  vpc_id         = module.vpc.vpc_id

  # доступ тільки з EKS вузлів
  allowed_security_group_ids = [module.eks.worker_sg_id]

  tags = {
    Project = "project"
    Env     = "dev"
  }
}
```
