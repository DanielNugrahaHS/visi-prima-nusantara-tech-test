## Step 1 – CloudFormation Stack Deployment

Langkah pertama adalah membuat infrastruktur dasar menggunakan AWS CloudFormation. Template digunakan untuk membuat resource pendukung seperti:
- VPC, Subnet, dan Security Group
- EC2 Instance untuk runner atau testing
- IAM Role dan Policy untuk akses ke S3, ECR, dan CloudWatch

### Deploy Stack
```bash
aws cloudformation deploy   --template-file infra/template.yaml   --stack-name devops-assessment-stack   --capabilities CAPABILITY_NAMED_IAM
```

### Verifikasi Resource
```bash
aws cloudformation describe-stacks --stack-name devops-assessment-stack
```
---

## Step 2 – Dockerfile Setup dan Containerization

### Build Image
```bash
cd mock-app
docker build -t devops-assessment:latest .
```

### Jalankan Container
```bash
docker run -d -p 8080:3000 devops-assessment:latest
```

### Verifikasi
```bash
docker ps
docker images
curl http://localhost:8080
```

---

## Step 3 – (Opsional) Push ke ECR

Jika image akan digunakan dalam CI/CD pipeline atau deploy ke EKS, push ke Amazon ECR:

```bash
aws ecr get-login-password --region ap-southeast-1 | docker login --username AWS --password-stdin <account-id>.dkr.ecr.ap-southeast-1.amazonaws.com

docker tag devops-assessment:latest <account-id>.dkr.ecr.ap-southeast-1.amazonaws.com/devops-assessment:latest

docker push <account-id>.dkr.ecr.ap-southeast-1.amazonaws.com/devops-assessment:latest
```

---

## Step 4 – Deploy to Kubernetes

Install atau upgrade release dengan Helm:

```bash
helm upgrade --install devops-assessment . -n test --create-namespace
```

Cek Pods apakah sudah running:

```bash
kubectl -n test get pods
kubectl -n test get svc 
```

---


