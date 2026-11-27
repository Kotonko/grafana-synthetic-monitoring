terraform {
  required_version = ">= 1.0.0"

  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = "~> 3.0"
    }
  }
}

provider "grafana" {
  url                  = var.grafana_url
  auth                 = var.grafana_auth_token
  sm_access_token      = var.sm_access_token
  sm_url               = "https://grafana.net"
}
