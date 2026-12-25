# Student Management System — End-to-End AWS CI/CD Pipeline

Automated container build and deployment pipeline for a Student Management web portal using **GitHub, AWS CodePipeline, CodeBuild, Amazon ECR, Amazon ECS (Fargate), and CloudFormation**.

## Architecture Flow
1. **Source:** Code pushes to GitHub trigger **AWS CodePipeline** via AWS CodeConnections.
2. **Build:** **AWS CodeBuild** executes `buildspec.yml` to build the Nginx container image and push versioned tags to **Amazon ECR**.
3. **Infrastructure as Code:** **AWS CloudFormation** provisions IAM roles (`infra/iam.yml`), VPC networking and Application Load Balancer (`infra/vpc-alb-ecs.yml`), and the ECS Fargate service (`infra/fargate-service-task.yml`).
4. **Deploy & Monitor:** **Amazon ECS** updates the running Fargate tasks behind the ALB while streaming container logs to **Amazon CloudWatch**.

## Project Structure
```text
student-management-aws-cicd/
├── app/
│   ├── index.html
│   └── contactus.html
├── infra/
│   ├── iam.yml
│   ├── vpc-alb-ecs.yml
│   └── fargate-service-task.yml
├── Dockerfile
├── buildspec.yml
├── appspec.yml
└── README.md
```
