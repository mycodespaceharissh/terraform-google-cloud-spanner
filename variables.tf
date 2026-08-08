variable "project_id" {
  type        = string
  description = "GCP Project ID"
}

variable "environment" {
  type        = string
  description = "Environment (dev, pre, prod)"
}

variable "instance_name" {
  type        = string
  description = "Spanner instance name"
}

variable "instance_config" {
  type        = string
  default     = "regional-us-central1"
  description = "Spanner instance config"
}

variable "node_count" {
  type        = number
  default     = 1
  description = "Number of nodes (ignored if processing_units is set)"
}

variable "processing_units" {
  type        = number
  default     = null
  description = "Processing units (1000 = 1 node). Preferred over node_count"
}

variable "database_name" {
  type        = string
  description = "Database name"
}

variable "ddl_statements" {
  type        = list(string)
  default     = []
  description = "DDL statements for tables"
}

variable "labels" {
  type    = map(string)
  default = {}
}

variable "kms_key" {
  type        = string
  default     = null
  description = "KMS key for CMEK (optional)"
}

variable "iam_members" {
  type = list(object({
    role   = string
    member = string
  }))
  default     = []
  description = "IAM members for database"
}
