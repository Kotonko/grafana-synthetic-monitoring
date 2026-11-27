resource "grafana_synthetic_monitoring_check_alerts" "http_uptime_alerts" {
  check_id = grafana_synthetic_monitoring_check.http_uptime.id

  alerts = [
    {
      name      = "ProbeFailureAlert"
      threshold = 1
      period    = "5m"
    },
    {
      name      = "TLSCertificateExpiryAlert"
      threshold = 14
      period    = "24h"
    }
  ]
}
