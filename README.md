# Red Hat Products - AWS Terraform Modules

## Overview

This repository provides production-ready Terraform modules for deploying **Red Hat Enterprise Linux (RHEL)** EC2 instances on AWS. The modules support both RHEL 7 and RHEL 8, offering flexibility from basic deployments to advanced enterprise configurations with custom networking, security, and storage options.

### Key Benefits

- **Official Red Hat AMIs** - Automatically selects the most recent official RHEL images
- **Two Deployment Options** - Choose between simple (RHEL 7) or advanced (RHEL 8) configurations
- **Production Ready** - Includes security best practices and encryption options
- **Modular Design** - Reusable modules that integrate seamlessly with existing Terraform projects
- **Well Documented** - Comprehensive documentation with usage examples

---

## Key Features

### RHEL 7 Module (redhat7)

**Ideal for**: Quick deployments, development environments, simple workloads

- **Simplified Configuration** - Minimal required parameters
- **Automatic AMI Selection** - Uses latest official RHEL 7 x86_64 AMI
- **Default Instance Type** - Preconfigured with t3.micro (customizable)
- **Basic Tagging** - Instance naming support
- **Quick Setup** - Get running in minutes

### RHEL 8 Module (redhat8)

**Ideal for**: Production environments, enterprise deployments, complex workloads

- **Advanced Networking** - VPC subnet and security group integration
- **Custom Storage** - Configurable root volume type, size, and encryption
- **Availability Zone Control** - Precise placement within AWS regions
- **Flexible Tagging** - Support for custom tag maps
- **Enhanced Outputs** - Additional metadata including private IP and AZ
- **Security Focused** - Built-in encryption options for data at rest

---

## Prerequisites

### Required Tools

- **Terraform** - Version 1.0 or higher
- **AWS CLI** - Configured with appropriate credentials  
- **Git** - For cloning the repository

### AWS Requirements

1. **AWS Account** with appropriate permissions
2. **IAM Credentials** with EC2 permissions
3. **EC2 Key Pair** - Created in your target AWS region
4. **VPC Infrastructure** (for RHEL 8 module)

---

## Module Documentation

### RHEL 7 Module

#### Input Variables

| Variable | Type | Required | Default | Description |
|----------|------|----------|---------|-------------|
| instance_type | string | No | t3.micro | EC2 instance type |
| key_name | string | Yes | - | Name of the EC2 key pair for SSH access |
| instance_name | string | No | redhat7-instance | Name tag assigned to the EC2 instance |

#### Outputs

| Output | Description |
|--------|-------------|
| instance_id | The unique identifier of the EC2 instance |
| public_ip | Public IP address for SSH access |

---

### RHEL 8 Module

#### Input Variables

| Variable | Type | Required | Description |
|----------|------|----------|-------------|
| instance_type | string | Yes | EC2 instance type |
| key_name | string | Yes | Name of the EC2 key pair for SSH access |
| subnet_id | string | Yes | VPC subnet ID where instance will be launched |
| security_group_ids | list(string) | Yes | List of security group IDs to attach |
| availability_zone | string | Yes | AWS availability zone |
| instance_name | string | Yes | Name tag for the instance |
| root_volume_type | string | Yes | EBS volume type (gp2, gp3, io1, io2) |
| root_volume_size | number | Yes | Root volume size in GB (minimum 10) |
| encrypt_root_volume | bool | Yes | Enable encryption for root volume |
| tags | map(string) | Yes | Additional tags as key-value pairs |

#### Outputs

| Output | Description |
|--------|-------------|
| instance_id | The unique identifier of the EC2 instance |
| public_ip | Public IP address for external access |
| private_ip | Private IP address within the VPC |
| availability_zone | The availability zone where instance is running |


---

## Usage Examples

### Example 1: Basic RHEL 7 Deployment

Create a  file in your Terraform project:



### Example 2: Advanced RHEL 8 Deployment



### Example 3: Multiple Instances




---

## Getting Started

### Step 1: Clone the Repository



### Step 2: Create Your Terraform Configuration

Create a new directory for your deployment:



Create a main.tf file with one of the examples above.

### Step 3: Initialize Terraform

[0m[1mTerraform initialized in an empty directory![0m

The directory has no Terraform configuration files. You may begin working
with Terraform immediately by creating Terraform configuration files.[0m

### Step 4: Review the Deployment Plan



### Step 5: Deploy the Infrastructure



Type yes when prompted to confirm the deployment.

### Step 6: Access Your Instance

Once deployment is complete, use the output values to access your instance:

[33m╷[0m[0m
[33m│[0m [0m[1m[33mWarning: [0m[0m[1mNo outputs found[0m
[33m│[0m [0m
[33m│[0m [0m[0mThe state file either has no outputs defined, or all the defined outputs
[33m│[0m [0mare empty. Please define an output in your configuration with the `output`
[33m│[0m [0mkeyword and run `terraform refresh` for it to become available. If you are
[33m│[0m [0musing interpolation, please verify the interpolated value is not empty. You
[33m│[0m [0mcan use the `terraform console` command to assist.
[33m╵[0m[0m

### Step 7: Clean Up (When Done)

To destroy the resources and avoid ongoing charges:


[0m[1m[32mNo changes.[0m[1m No objects need to be destroyed.[0m

[0mEither you have not created any objects yet or the existing objects were
already deleted outside of Terraform.
[0m[1m[32m
Destroy complete! Resources: 0 destroyed.
[0m

---

## Security Considerations

### Best Practices

1. **SSH Key Management**
   - Never commit private keys to version control
   - Use SSH key pairs with strong passphrases
   - Rotate keys regularly

2. **Security Groups**
   - Follow the principle of least privilege
   - Restrict SSH access (port 22) to known IP ranges
   - Use security group rules instead of 0.0.0.0/0 when possible

3. **Encryption**
   - Always enable encrypt_root_volume = true for production workloads
   - Use AWS KMS for additional encryption key management

4. **IAM Permissions**
   - Use IAM roles with minimum required permissions
   - Avoid using root account credentials
   - Enable MFA for AWS console access

5. **Network Isolation**
   - Deploy instances in private subnets when possible
   - Use bastion hosts or AWS Systems Manager Session Manager for access
   - Implement network ACLs for additional security

6. **Monitoring and Logging**
   - Enable VPC Flow Logs
   - Use AWS CloudWatch for instance monitoring
   - Configure CloudTrail for API activity logging

---

## Deployment Parameters Guide

### Instance Type Selection

Choose the appropriate instance type based on your workload:

| Instance Type | vCPUs | Memory | Use Case |
|--------------|-------|--------|----------|
| t3.micro | 2 | 1 GB | Development, testing |
| t3.small | 2 | 2 GB | Small applications, web servers |
| t3.medium | 2 | 4 GB | Medium workloads, databases |
| m5.large | 2 | 8 GB | General purpose applications |
| m5.xlarge | 4 | 16 GB | High-performance applications |
| c5.xlarge | 4 | 8 GB | Compute-intensive workloads |

### Volume Type Selection

| Volume Type | Performance | Use Case | Cost |
|------------|-------------|----------|------|
| gp2 | 3 IOPS/GB (max 16,000) | General purpose | Low |
| gp3 | 3,000 IOPS baseline | Better performance/cost | Medium |
| io1 | Up to 64,000 IOPS | High-performance databases | High |
| io2 | Up to 64,000 IOPS | Mission-critical workloads | Very High |

### Recommended Volume Sizes

- **Minimum**: 10 GB (RHEL OS only)
- **Small Applications**: 20-30 GB
- **Standard Deployments**: 50-100 GB
- **Database Servers**: 100-500 GB
- **Large Applications**: 500+ GB

---

## Troubleshooting

### Common Issues and Solutions

#### Issue: Terraform Init Fails

**Error**: Failed to download provider

**Solution**:

Check internet connectivity and retry initialization:

[0m[1mTerraform initialized in an empty directory![0m

The directory has no Terraform configuration files. You may begin working
with Terraform immediately by creating Terraform configuration files.[0m

#### Issue: Authentication Error

**Error**: Error configuring Terraform AWS Provider: no valid credential sources

**Solution**:

AWS Access Key ID [None]: 

#### Issue: Invalid Key Pair

**Error**: InvalidKeyPair.NotFound: The key pair does not exist

**Solution**:



#### Issue: Subnet Not Found

**Error**: InvalidSubnetID.NotFound: The subnet ID does not exist

**Solution**:



#### Issue: Instance Launch Fails

**Error**: Insufficient capacity or VcpuLimitExceeded

**Solution**:
- Try a different instance type
- Request a limit increase in AWS Service Quotas
- Try a different availability zone

#### Issue: Cannot SSH to Instance

**Symptoms**: Connection timeout or refused

**Solution**:



---

## Additional Resources

### Official Documentation

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS EC2 User Guide](https://docs.aws.amazon.com/ec2/)
- [Red Hat Enterprise Linux Documentation](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/)
- [Terraform Module Best Practices](https://www.terraform.io/docs/modules/index.html)

### Red Hat AMI Information

- **Owner ID**: 309956199498 (Official Red Hat AWS Account)
- **AMI Naming Convention**: 
  - RHEL 7: RHEL-7.*-x86_64-*
  - RHEL 8: RHEL-8.*-x86_64-*
- **Marketplace**: [Red Hat Enterprise Linux on AWS](https://aws.amazon.com/marketplace/pp/prodview-mcb3hlz3vqxb2)

### Terraform Commands Reference

[0m[1mTerraform initialized in an empty directory![0m

The directory has no Terraform configuration files. You may begin working
with Terraform immediately by creating Terraform configuration files.[0m
[32m[1mSuccess![0m The configuration is valid.
[0m
The state file is empty. No resources are represented.
[33m╷[0m[0m
[33m│[0m [0m[1m[33mWarning: [0m[0m[1mNo outputs found[0m
[33m│[0m [0m
[33m│[0m [0m[0mThe state file either has no outputs defined, or all the defined outputs
[33m│[0m [0mare empty. Please define an output in your configuration with the `output`
[33m│[0m [0mkeyword and run `terraform refresh` for it to become available. If you are
[33m│[0m [0musing interpolation, please verify the interpolated value is not empty. You
[33m│[0m [0mcan use the `terraform console` command to assist.
[33m╵[0m[0m

[0m[1m[32mNo changes.[0m[1m No objects need to be destroyed.[0m

[0mEither you have not created any objects yet or the existing objects were
already deleted outside of Terraform.
[0m[1m[32m
Destroy complete! Resources: 0 destroyed.
[0m

---

## Contributing

Contributions are welcome! Please follow these guidelines:

1. **Fork the repository**
2. **Create a feature branch** (git checkout -b feature/amazing-feature)
3. **Make your changes**
4. **Test thoroughly**
5. **Commit your changes** (git commit -m Add
