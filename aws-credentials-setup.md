# AWS Credentials Setup

## 1. Create AWS credentials directory

```bash
mkdir -p ~/.aws
```

## 2. Create credentials file

```bash
touch ~/.aws/credentials
```

## 3. Edit credentials file

Add your AWS access keys to `~/.aws/credentials`:

```ini
[default]
aws_access_key_id = AKIAIOSFODNN7EXAMPLE
aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY

[dev]
aws_access_key_id = AKIAI44QH8DHBEXAMPLE
aws_secret_access_key = je7MtGbClwBF/2Zp9Utk/h3yCo8nvbEXAMPLEKEY

[prod]
aws_access_key_id = AKIAIOSFODNN7EXAMPLE
aws_secret_access_key = wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY
```

## 4. Create config file (optional)

```bash
touch ~/.aws/config
```

Add default region and output format to `~/.aws/config`:

```ini
[default]
region = us-east-1
output = json

[profile dev]
region = us-west-2
output = table

[profile prod]
region = us-east-1
output = json
```

## 5. Test configuration

```bash
aws sts get-caller-identity
```

## 6. Use specific profile

```bash
aws s3 ls --profile dev
```

## Security Notes

- Never commit credentials to git
- Use IAM roles when possible
- Rotate keys regularly
- Set minimal permissions
