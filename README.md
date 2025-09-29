Sports Highlights Ingestion & Processing Pipeline.An automated pipeline for sports highlights, powered by AWS + Docker + Terraform.
workflow of the task.
Fetch highlights → Pulls data from RapidAPI with league/date filters.

Download & upload : Saves highlight videos directly to Amazon S3.
Process videos : Generates multiple renditions using AWS MediaConvert.
Store metadata : Keeps JSON metadata + execution logs in S3.
Dockerized : Runs seamlessly inside a container on EC2.
Auto-scheduled : Triggered by EventBridge.
Infrastructure as Code : Full AWS setup managed with Terraform.

AWS account with permissions for EC2, S3, IAM, MediaConvert, EventBridge
RapidAPI account + Sports Highlights API key
Docker installed
AWS CLI configured
Python3
Terraform

sports-infra/

     Dockerfile
     README.md
     pipeline.py
     requirements.txt
     venv/
     main.tf
     variables.tf
     outputs.tf
     providers.tf
     terraform.tfstate

<img width="1907" height="569" alt="image" src="https://github.com/user-attachments/assets/c93f1c31-937f-404f-93c6-af52e8129ad3" />

<img width="1511" height="527" alt="image" src="https://github.com/user-attachments/assets/351d1563-4328-4620-bf36-f11b3c163620" />

(https://github.com/user-attachments/assets/4a38fb9c-c3c7-45d6-9e68-446178e1f2f0)

