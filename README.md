# Packer Demo — Ubuntu 24.04 without SSM Agent

Builds a custom Ubuntu 24.04 AMI with the AWS SSM Agent removed.

## Prerequisites

- [Packer](https://developer.hashicorp.com/packer/install) >= 1.9
- AWS credentials configured (`aws configure` or env vars)

## Install Plugin

```bash
packer plugins install github.com/hashicorp/amazon
```

## Files

| File                     | Purpose                                     |
| ------------------------ | ------------------------------------------- |
| `aws_linux_image.pkr.hcl` | Packer template (source AMI + SSM removal)  |
| `variables.pkr.hcl`       | Variable defaults                           |
| `variables.pkrvars.hcl`   | Overrides (owner, region)                   |

## Build

```bash
packer init .
packer build -var-file="variables.pkrvars.hcl" .
```

Output AMI name: `<owner>-ubuntu-no-ssm-agent-<timestamp>`

## Customize

Edit `variables.pkrvars.hcl`:

```hcl
owner      = "zin"
aws_region = "ap-southeast-1"
```

## Use in Another Region

AMIs are region-specific. Copy after build:

```bash
aws ec2 copy-image \
  --source-region ap-southeast-1 \
  --source-image-id ami-xxxxxxxxxxxxxxxxx \
  --region us-east-1 \
  --name "ubuntu-24.04-no-ssm-copy"
```

Or add to the `source` block for auto-copy:

```hcl
ami_regions = ["us-east-1", "eu-west-1"]
```

## Verify

Launch an instance and run:

```bash
snap list | grep amazon-ssm-agent   # should return nothing
```