# Lambda Master - Alexa Skills Development

Python-based Alexa Skills development using AWS Lambda and uv package manager.

## Setup

### 1. AWS IAM Setup
```bash
./setup-lambda-alexa-user.sh
```

Creates IAM user `joao.eurico` with Lambda and Alexa development permissions.

### 2. Python Environment
```bash
uv init
uv add boto3 ask-sdk-core
```

### 3. Project Structure
```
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
- Lambda: Full access
- Alexa: Skills development
- CloudWatch: Logs access
- IAM: Role management for Lambda execution
