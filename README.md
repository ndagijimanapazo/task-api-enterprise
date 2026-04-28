# Task API Azure Deployment (Full DevOps Setup)

## Overview
This project demonstrates:
- Node.js API
- Terraform Infrastructure
- CI/CD with GitHub Actions
- Azure App Service (UAT, PreProd, Prod)

## Steps

### 1. Run Locally
cd app
npm install
node app.js

### 2. Terraform Deployment
cd terraform
terraform init
terraform apply

### 3. GitHub Setup
- Push repo
- Add secrets (publish profiles)

### 4. Deployment Flow
uat -> preprod -> main

## Endpoints
GET /tasks
POST /tasks

## Notes
- Use environment variables for production
- Add database if needed
