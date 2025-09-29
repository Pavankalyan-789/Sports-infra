# ==== EC2 Config ====
variable "instance_ami" {
  description = "AMI ID for the EC2 instance (e.g., Amazon Linux 2 or Ubuntu)"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for running the pipeline"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "Name of the key pair to use for EC2 SSH access"
  type        = string
  default     = null
}

# ==== S3 Buckets ====
variable "s3_bucket_metadata" {
  description = "S3 bucket name for storing API metadata (JSON highlights)"
  type        = string
    default     = "sports-highlights-metadata-123"
}

variable "s3_bucket_videos" {
  description = "S3 bucket name for storing raw/downloaded videos"
  type        = string
  default     = "sports-highlights-videos-123"
}

variable "s3_bucket_logs" {
  description = "S3 bucket name for storing pipeline logs"
  type        = string
  default     = "sports-highlights-logs-123"
}

# ==== IAM ====
variable "ec2_role_name" {
  description = "IAM role name for the EC2 instance running the pipeline"
  type        = string
    default     = "newpipeline-ec2-role"
}

variable "ec2_profile_name" {
  description = "Instance profile name for attaching IAM role to EC2"
  type        = string
  default     = "newpipeline-ec2-profile"
}

# ==== EventBridge ====
variable "eventbridge_rule_name" {
  description = "Name of the EventBridge rule for scheduling the pipeline"
  type        = string
  default     = "pipeline-daily-trigger"
}

variable "eventbridge_schedule_expression" {
  description = "Schedule expression for EventBridge (CRON or rate)"
  type        = string
  default     = "cron(0 10 * * ? *)"
  
variable "rapidapi_key" {
  description = "RapidAPI authentication key"
  type        = string
  sensitive   = true
}
