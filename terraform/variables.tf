variable "environment" {
  description = "Target deployment environment"
  type        = string
  default     = "dev"
}

variable "host_owner" {
  description = "Owner of the Sentinel Linux baseline config"
  type        = string
  default     = "Prashanth G K"
}
