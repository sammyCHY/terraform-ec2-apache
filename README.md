# Modular EC2 and Apache Deployment with Terraform

A Terraform learning project that separates AWS EC2 instance and security group configuration into modules, and uses a user-data script to install Apache.

## Repository contents

- `modules/ec2/` — EC2 module.
- `modules/security_group/` — security group module.
- `apache_userdata.sh` — startup script for Apache.
- Root Terraform files — provider, variables, module wiring, and outputs.

## Prerequisites

Terraform, AWS CLI, an AWS profile with the required permissions, and a configured deployment region.

## Review and plan

From the repository root:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan
```

Review the security group rules and the complete plan before applying. Restrict inbound access to the minimum required CIDRs; do not expose administration ports to the public internet. EC2 resources can incur charges, so review the destroy plan when the exercise is complete.

## Project context

Hands-on Terraform practice. Screenshots document parts of the process; they do not imply production use.
