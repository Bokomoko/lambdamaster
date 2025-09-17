# AWS Dev Profile and Minimal IAM Policy

This project assumes you already have an IAM user (issued by your admin) and credentials configured locally. Do NOT create users from this repository.

## 1) Configure local AWS profile

Store your credentials in `~/.aws/credentials` and your config in `~/.aws/config`.

`~/.aws/credentials`:

```ini
[alexa-dev]
aws_access_key_id = YOUR_ACCESS_KEY_ID
aws_secret_access_key = YOUR_SECRET_ACCESS_KEY
```

`~/.aws/config`:

```ini
[profile alexa-dev]
region = us-east-1
output = json
```

Test the profile:

```bash
aws sts get-caller-identity --profile alexa-dev
```

Tip (recommended): If your organization uses AWS IAM Identity Center (SSO), prefer SSO over long-lived access keys and configure using `aws configure sso` to obtain a named profile (e.g., `alexa-dev`).

## 2) Minimal IAM policy for Alexa/Lambda development

Attach the following customer-managed policy to the developer principal (user or, preferably, role assumed by the developer). Scope resources to your account, regions, ARNs, and specific function/log group names whenever possible.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "LambdaDeployAndManage",
      "Effect": "Allow",
      "Action": [
        "lambda:CreateFunction",
        "lambda:UpdateFunctionCode",
        "lambda:UpdateFunctionConfiguration",
        "lambda:GetFunction",
        "lambda:ListFunctions",
        "lambda:PublishVersion",
        "lambda:CreateAlias",
        "lambda:UpdateAlias",
        "lambda:DeleteAlias",
        "lambda:TagResource",
        "lambda:UntagResource",
        "lambda:AddPermission",
        "lambda:RemovePermission",
        "lambda:InvokeFunction"
      ],
      "Resource": "*"
    },
    {
      "Sid": "LogsForLambda",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogGroups",
        "logs:DescribeLogStreams",
        "logs:PutRetentionPolicy"
      ],
      "Resource": "*"
    },
    {
      "Sid": "IamPassLambdaExecutionRole",
      "Effect": "Allow",
      "Action": [
        "iam:PassRole",
        "iam:GetRole"
      ],
      "Resource": "arn:aws:iam::YOUR_ACCOUNT_ID:role/LambdaExecutionRole"
    },
    {
      "Sid": "AlexaSkillLinking",
      "Effect": "Allow",
      "Action": [
        "lambda:AddPermission",
        "lambda:RemovePermission"
      ],
      "Resource": "*"
    }
  ]
}
```

Notes:

- Replace `YOUR_ACCOUNT_ID` and `LambdaExecutionRole` with your actual role ARN used by Lambda at runtime.
- Consider replacing `"Resource": "*"` with specific ARNs for your Lambda functions and log groups, e.g.,
  - `arn:aws:lambda:us-east-1:YOUR_ACCOUNT_ID:function:your-func-name`
  - `arn:aws:logs:us-east-1:YOUR_ACCOUNT_ID:log-group:/aws/lambda/your-func-name:*`
- The Alexa developer operations (skill create/update) are managed via the Alexa Developer Console / ASK CLI and don’t map directly to AWS IAM. The key AWS permission needed for Alexa->Lambda is managing the Lambda permission that allows the Alexa service principal to invoke your function.

## 3) Typical Lambda execution role (for reference)

This is the role your Lambda function assumes at runtime. It is different from the developer policy above.

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "BasicLogging",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Resource": "*"
    }
  ]
}
```

Attach AWS managed policy `AWSLambdaBasicExecutionRole` or equivalent to your Lambda execution role.

## 4) Using the profile in this repo

Set the profile with AWS CLI or environment variables when building/deploying:

```bash
export AWS_PROFILE=alexa-dev
export AWS_REGION=us-east-1
```

Or pass `--profile alexa-dev` to CLI commands.
