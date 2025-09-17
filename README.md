# Lambda Master - Alexa Skills Development

Python-based Alexa Skills development using AWS Lambda and uv package manager.

## Setup

### 1. AWS Profile & Permissions

This repository assumes you already have an IAM user/role authorized by your organization and a local AWS profile configured. Do not create users from this project.

See `docs/aws-dev-profile-and-policy.md` to:

- configure your `~/.aws/credentials`/`~/.aws/config` profile (e.g., `alexa-dev`)
- apply a minimal policy for developing and deploying Lambda functions used by Alexa

### 2. Python Environment

```bash
uv init
uv add boto3 ask-sdk-core
```

### 3. Project Structure

```text
lambdamaster/
├── src/           # Python source code
├── skills/        # Alexa skill definitions
├── lambda/        # Lambda function code
└── docs/          # Documentation
```

## Development

- **Package Manager**: uv only
- **Runtime**: Python 3.x
- **Services**: AWS Lambda, Alexa Skills Kit
- **Deployment**: AWS CLI + Lambda functions

## IAM Permissions

Refer to `docs/aws-dev-profile-and-policy.md` for a minimal, scoped developer policy and the recommended Lambda execution role. Avoid wildcard ("*") resources where possible.
