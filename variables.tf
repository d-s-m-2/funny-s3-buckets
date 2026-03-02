variable "bucket_name" {
  description = "Name of the S3 bucket to create."
  type        = string

  validation {
    condition     = length(var.bucket_name) >= 3 && length(var.bucket_name) <= 63
    error_message = "bucket_name must be between 3 and 63 characters."
  }
}

variable "tags" {
  description = "Tags to apply to the bucket."
  type        = map(string)
  default     = {}
}

variable "force_destroy" {
  description = "Whether to delete all objects when destroying the bucket."
  type        = bool
  default     = false
}

variable "enable_versioning" {
  description = "Enable S3 versioning."
  type        = bool
  default     = true
}

variable "block_public_access" {
  description = "Apply S3 Public Access Block (recommended)."
  type        = bool
  default     = true
}

variable "enable_sse" {
  description = "Enable server-side encryption."
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "SSE algorithm. Use AES256 or aws:kms."
  type        = string
  default     = "AES256"

  validation {
    condition     = contains(["AES256", "aws:kms"], var.sse_algorithm)
    error_message = "sse_algorithm must be either AES256 or aws:kms."
  }
}

variable "kms_key_id" {
  description = "KMS key ID/ARN to use when sse_algorithm is aws:kms. Leave null for AES256."
  type        = string
  default     = null
}

variable "bucket_key_enabled" {
  description = "Enable S3 Bucket Key when using SSE-KMS (reduces KMS costs). Ignored for AES256."
  type        = bool
  default     = true
}
