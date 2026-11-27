variable "grafana_url" {
  description = "Grafana Cloud stack URL (e.g., https://grafana.net)"
  type        = string
}

variable "grafana_auth_token" {
  description = "Grafana Cloud Service Account token"
  type        = string
  sensitive   = true
}

variable "sm_access_token" {
  description = "Grafana Synthetic Monitoring API access token"
  type        = string
  sensitive   = true
}

variable "check_frequency_ms" {
  description = "Check execution interval in milliseconds (60000ms = 60s)"
  type        = number
  default     = 60000
}

variable "check_timeout_ms" {
  description = "Maximum check execution timeout in milliseconds"
  type        = number
  default     = 5000
}
