data "grafana_synthetic_monitoring_probes" "main" {}

resource "grafana_synthetic_monitoring_check" "http_uptime" {
  job       = "web-app-http-uptime"
  target    = "https://httpbin.org"
  enabled   = true
  frequency = var.check_frequency_ms
  timeout   = var.check_timeout_ms

  probes = [
    data.grafana_synthetic_monitoring_probes.main.probes.CapeTown,
    data.grafana_synthetic_monitoring_probes.main.probes.London,
    data.grafana_synthetic_monitoring_probes.main.probes.NorthVirginia,
  ]

  labels = {
    env  = "production"
    tier = "frontend"
  }

  settings {
    http {
      method             = "GET"
      valid_status_codes = [200]
      fail_if_body_not_matches_regexp = [
        "Herman Melville"
      ]
      fail_if_ssl = false
    }
  }
}

resource "grafana_synthetic_monitoring_check" "dns_resolution" {
  job       = "grafana-dns-check"
  target    = "grafana.com"
  enabled   = true
  frequency = var.check_frequency_ms
  timeout   = var.check_timeout_ms

  probes = [
    data.grafana_synthetic_monitoring_probes.main.probes.CapeTown,
    data.grafana_synthetic_monitoring_probes.main.probes.London,
    data.grafana_synthetic_monitoring_probes.main.probes.NorthVirginia,
  ]

  labels = {
    env  = "production"
    tier = "dns"
  }

  settings {
    dns {
      record_type        = "A"
      valid_r_codes      = ["NOERROR"]
    }
  }
}
