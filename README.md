# Yelp Data Analysis with EMR and Spark

This project sets up AWS infrastructure for analyzing Yelp dataset using EMR and Spark with a modular Terraform approach.

## Architecture

The infrastructure is organized into three modules:

- **Networking**: VPC, subnet, security groups, and routing
- **Storage**: S3 bucket for data storage and EMR logs
- **Compute**: EMR cluster with Spark for data processing

## Features

- Modular Terraform structure for better organization and reusability
- Automatic tagging with CreatedBy (IAM username) for resource tracking
- S3 bucket with sample Yelp JSON data
- EMR cluster configured with Spark, Hadoop, Hive, and Hue

## Prerequisites

1. Create an EC2 Key Pair named "pro2" in the AWS Console:
   - Go to EC2 → Key Pairs → Create key pair
   - Name: `pro2`
   - Download and save the .pem file securely

## Usage

1. Initialize Terraform:
   ```bash
   terraform init
   ```

2. Plan the deployment:
   ```bash
   terraform plan
   ```

3. Apply the configuration:
   ```bash
   terraform apply
   ```

## Configuration

Key variables can be customized in `variables.tf`:
- AWS region (default: us-east-2)
- VPC and subnet CIDR blocks
- S3 bucket name
- EC2 key pair name

## Sample Data

The project includes sample Yelp dataset files that are automatically uploaded to S3:
- Business data
- Check-in data
- Review data
- Tip data
- User data