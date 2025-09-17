#!/bin/bash

# Create IAM user
aws iam create-user --user-name joao.eurico

# Create custom policy
aws iam create-policy \
  --policy-name LambdaAlexaDeveloper \
  --policy-document file://lambda-alexa-policy.json

# Get policy ARN
POLICY_ARN=$(aws iam list-policies --query 'Policies[?PolicyName==`LambdaAlexaDeveloper`].Arn' --output text)

# Attach policy to user
aws iam attach-user-policy \
  --user-name joao.eurico \
  --policy-arn $POLICY_ARN

# Create access keys
aws iam create-access-key --user-name joao.eurico

echo "User created with Lambda and Alexa development permissions"
