# DevOps Infrastructure on AWS with Terraform, Helm, Jenkins & Argo CD

## Опис проєкту

Цей проєкт реалізує повну DevOps-інфраструктуру на **AWS** з використанням **Terraform** і включає такі компоненти:

- **VPC** — із публічними та приватними підмережами, NAT та маршрутизацією;
- **S3 + DynamoDB** — для збереження та блокування Terraform state;
- **ECR** — приватний реєстр контейнерних образів;
- **EKS** — Kubernetes-кластер для запуску застосунків;
- **RDS / Aurora** — база даних PostgreSQL;
- **Jenkins** — CI-сервер для збірки Docker-образів та оновлення Helm chart;
- **Argo CD** — GitOps-система для автоматичного деплою застосунків;
- **Prometheus + Grafana** — моніторинг і візуалізація;
- **Django App** — приклад вебзастосунку, контейнеризований у Docker і задеплоєний у кластер.

---

## Кроки для розгортання

### 1. Ініціалізація Terraform

```bash
terraform init
terraform plan
terraform apply
```

### 2. Підключення до кластера EKS

aws eks update-kubeconfig --region <region> --name project-eks
kubectl get nodes

### 3. Перевірка Jenkins

kubectl port-forward svc/jenkins 8080:8080 -n jenkins

### 4. Перевірка Argo CD

kubectl port-forward svc/argocd-server 8081:443 -n argocd

### 5. Перевірка Grafana (Prometheus stack)

kubectl port-forward svc/grafana 3000:80 -n monitoring

## CI/CD Pipeline

Jenkins збирає Docker-образ Django (Kaniko);

Образ пушиться в ECR;

Jenkins оновлює charts/django-app/values.yaml з новим тегом;

Jenkins пушить зміни в Git;

Argo CD підхоплює зміни і деплоїть нову версію застосунку в EKS.
