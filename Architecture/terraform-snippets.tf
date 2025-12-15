# Terraform Snippets for S3 + KMS + IAM Least Privilege for Upload

# KMS Key for S3 Encryption
resource "aws_kms_key" "s3_upload_key" {
  description             = "KMS key for S3 upload encryption"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  
  tags = {
    Name = "s3-upload-encryption-key"
  }
}

resource "aws_kms_alias" "s3_upload_key_alias" {
  name          = "alias/s3-upload-key"
  target_key_id = aws_kms_key.s3_upload_key.key_id
}

# S3 Bucket for Raw Uploads
resource "aws_s3_bucket" "raw_uploads" {
  bucket = "company-fintech-raw-uploads"
  
  tags = {
    Name = "Raw Uploads Bucket"
  }
}

# S3 Bucket Ownership and ACL
resource "aws_s3_bucket_ownership_controls" "raw_uploads" {
  bucket = aws_s3_bucket.raw_uploads.id
  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "raw_uploads" {
  depends_on = [aws_s3_bucket_ownership_controls.raw_uploads]
  bucket = aws_s3_bucket.raw_uploads.id
  acl    = "private"
}

# S3 Bucket Versioning
resource "aws_s3_bucket_versioning" "raw_uploads" {
  bucket = aws_s3_bucket.raw_uploads.id
  versioning_configuration {
    status = "Enabled"
  }
}

# S3 Server-Side Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "raw_uploads" {
  bucket = aws_s3_bucket.raw_uploads.id
  
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = aws_kms_key.s3_upload_key.arn
      sse_algorithm     = "aws:kms"
    }
  }
}

# S3 Bucket Policy for Uploads
resource "aws_s3_bucket_policy" "raw_uploads" {
  bucket = aws_s3_bucket.raw_uploads.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "RequireTLS"
        Effect    = "Deny"
        Principal = "*"
        Action    = "s3:*"
        Resource = [
          aws_s3_bucket.raw_uploads.arn,
          "${aws_s3_bucket.raw_uploads.arn}/*"
        ]
        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })
}

# IAM Role for Upload Service
resource "aws_iam_role" "upload_service_role" {
  name = "upload-service-role"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
  
  tags = {
    Name = "Upload Service Role"
  }
}

# IAM Policy for S3 Uploads
resource "aws_iam_policy" "s3_upload_policy" {
  name        = "s3-upload-policy"
  description = "Policy for S3 upload operations"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:PutObjectAcl"
        ]
        Resource = [
          "${aws_s3_bucket.raw_uploads.arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "s3:GetBucketLocation",
          "s3:ListBucket",
          "s3:ListBucketMultipartUploads"
        ]
        Resource = [
          aws_s3_bucket.raw_uploads.arn
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "kms:GenerateDataKey",
          "kms:Decrypt"
        ]
        Resource = [
          aws_kms_key.s3_upload_key.arn
        ]
      }
    ]
  })
}

# Attach Policy to Role
resource "aws_iam_role_policy_attachment" "upload_service_s3_policy" {
  role       = aws_iam_role.upload_service_role.name
  policy_arn = aws_iam_policy.s3_upload_policy.arn
}

# IAM User for Developer Access (Example)
resource "aws_iam_user" "developer" {
  name = "developer-user"
  
  tags = {
    Department = "Engineering"
  }
}

# Limited Policy for Developer (Read-Only)
resource "aws_iam_policy" "developer_readonly_policy" {
  name        = "developer-readonly-policy"
  description = "Read-only policy for developers"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = [
          aws_s3_bucket.raw_uploads.arn,
          "${aws_s3_bucket.raw_uploads.arn}/*"
        ]
      },
      {
        Effect = "Allow"
        Action = [
          "kms:Decrypt",
          "kms:DescribeKey"
        ]
        Resource = [
          aws_kms_key.s3_upload_key.arn
        ]
      }
    ]
  })
}

# Attach Read-Only Policy to Developer
resource "aws_iam_user_policy_attachment" "developer_readonly" {
  user       = aws_iam_user.developer.name
  policy_arn = aws_iam_policy.developer_readonly_policy.arn
}