# Localemu terraform aws

A **free, local starter kit for learning Terraform on AWS** — without a real AWS account and without spending a cent.

It runs [localemu](https://github.com/localemu/localemu), an AWS cloud emulator, inside Docker and provisions resources against it with Terraform. You get the real Terraform + AWS provider workflow (`init` / `plan` / `apply` / `destroy`) against an emulated cloud, so you can experiment freely and break things safely.

## Overview

- **localemu** exposes an AWS-compatible API gateway on `http://localhost:4566`.
- **Terraform** targets that gateway instead of real AWS, so `plan`/`apply` create resources locally.
- A **Makefile** wraps the common Docker Compose and Terraform commands.

Every AWS SDK, CLI, and Terraform call is pointed at the local endpoint, letting you build and iterate without touching a real account or incurring costs.

## Requirements

- Docker + Docker Compose
- Terraform `>= 1.6`
- GNU Make
- A running Docker daemon (localemu mounts `/var/run/docker.sock` to launch container-backed services such as Lambda)

## Getting started

```bash
# 1. Create your local environment file
cp .env.example .env

# 2. Start localemu
make up

# 3. Check that the gateway is healthy
make health

# 4. Provision the example resources
make tf-init
make tf-plan
make tf-apply
```

After `apply`, Terraform prints the created resource names. Verify them with the AWS CLI:

```bash
awsemu s3 ls
awsemu dynamodb list-tables
```

When you are done, remove everything:

```bash
make tf-destroy   # remove the Terraform resources
make clean        # stop localemu and delete persisted data
```

## What's included

This repo ships a tiny, working Terraform example so you have something to apply on day one:

- an **S3 bucket** with versioning enabled;
- a **DynamoDB table** with a single partition key.

They live in `terraform/main.tf` and `terraform/outputs.tf`. Edit them, add new `.tf` files, or delete them and start from scratch — that's the point.

## Configuration

Copy `.env.example` to `.env` and adjust as needed. The AWS credentials are dummy values used only for local testing.

| Variable                | Default                | Description                                   |
| ----------------------- | ---------------------- | --------------------------------------------- |
| `PERSISTENCE`           | `1`                    | Persist state across restarts (`0` disables)  |
| `DEBUG`                 | `0`                    | Enable verbose localemu logs                  |
| `GATEWAY_LISTEN`        | `0.0.0.0:4566`         | Gateway listen address                        |
| `LAMBDA_DOCKER_NETWORK` | `localemu`             | Docker network used for Lambda containers     |
| `AWS_ENDPOINT_URL`      | `http://localhost:4566`| Endpoint for the AWS CLI/SDK                  |
| `AWS_DEFAULT_REGION`    | `us-east-1`            | Region used for local calls                   |

State is stored in the `localemu-data` Docker volume when persistence is enabled.

## Make commands

Run `make` (or `make help`) to list all available commands.

### localemu

| Command        | Description                                       |
| -------------- | ------------------------------------------------- |
| `make up`      | Start localemu in the background                  |
| `make down`    | Stop and remove containers                        |
| `make restart` | Restart localemu                                  |
| `make logs`    | Follow localemu logs                              |
| `make ps`      | Show container status                             |
| `make shell`   | Open a shell inside the localemu container        |
| `make health`  | Check the gateway health endpoint                 |
| `make pull`    | Pull the latest localemu image                    |
| `make clean`   | Stop containers and remove the persistence volume |

### Terraform

| Command            | Description                        |
| ------------------ | ---------------------------------- |
| `make tf-init`     | Initialize Terraform               |
| `make tf-plan`     | Preview changes                    |
| `make tf-apply`    | Apply changes                      |
| `make tf-destroy`  | Destroy managed resources          |
| `make tf-fmt`      | Format Terraform files             |
| `make tf-validate` | Validate the configuration         |

## Using the AWS CLI

With `.env` loaded, point the CLI at the local endpoint:

```bash
aws --endpoint-url http://localhost:4566 s3 ls
```

Or use `awsemu`, a thin AWS CLI wrapper that auto-configures the endpoint, credentials, and region:

```bash
awsemu s3 ls
```

Install it on the host with `pip install localemu[runtime]`.

> **Note:** `aws` and `awsemu` are host-side client tools — run them on your machine, not inside the container. `make shell` opens the emulator (server) container only for inspection; the AWS CLI is not bundled there.

## How Terraform talks to localemu

The `terraform/` directory configures the AWS provider to route every service call to the local gateway (see `terraform/provider.tf`). Supported endpoints include S3, DynamoDB, Lambda, SQS, SNS, IAM, STS, CloudWatch, CloudFormation, Secrets Manager, Step Functions, Kinesis, API Gateway, EC2, and Route 53.

The key trick is the provider's `endpoints` block plus the `skip_*` flags, which stop the AWS provider from trying to reach real AWS for credential and account validation.

## Project structure

```
.
├── docker-compose.yml   # localemu service definition
├── Makefile             # localemu + Terraform command wrappers
├── .env.example         # environment template
└── terraform/
    ├── versions.tf      # Terraform + provider version constraints
    ├── provider.tf      # AWS provider pointed at localemu
    ├── variables.tf     # project name, region, credentials, and endpoint
    ├── main.tf          # example resources (S3 bucket + DynamoDB table)
    └── outputs.tf       # outputs for the example resources
```

## Notes

- The AWS credentials in this repo are well-known dummy values and are **not** real secrets.
- `.env` and Terraform state files are gitignored.
- Tear everything down with `make clean` to also remove persisted data.

## About localemu

localemu is an AWS cloud emulator that runs a large set of AWS services locally, on a single endpoint. It is what makes the free, offline workflow in this repo possible.

- **Website:** https://localemu.cloud
- **Documentation:** https://localemu.cloud/docs/
- **Quick Start:** https://localemu.cloud/docs/quickstart/
- **Terraform integration:** https://localemu.cloud/docs/
- **GitHub:** https://github.com/localemu/localemu
- **PyPI:** https://pypi.org/project/localemu/

This starter is a community example and is not affiliated with the localemu project. All product names and trademarks belong to their respective owners.

## Learn more about Terraform

- Terraform docs: https://developer.hashicorp.com/terraform/docs
- AWS provider reference: https://registry.terraform.io/providers/hashicorp/aws/latest/docs
