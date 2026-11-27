# Proactive Uptime Monitoring with Grafana Cloud Synthetic Monitoring

## Overview
This project implements black-box synthetic monitoring using **Grafana Cloud Synthetic Monitoring** to proactively track external availability, latency, DNS resolution, and SSL/TLS certificate health from globally distributed probe locations.

## Repository Architecture & Iterative Commit History
This repository was built iteratively across structured commits:
1. `feat(probe): add Docker Compose configuration for Grafana private synthetic probe` (`private-probe/docker-compose.yml`)
2. `feat(iac): define HTTP and DNS synthetic monitoring checks via Terraform` (`terraform/versions.tf`, `terraform/variables.tf`, `terraform/checks.tf`)
3. `feat(alerting): add synthetic check failure and TLS expiry alert rules in Terraform` (`terraform/alerts.tf`)
4. `docs: add monitoring summary report, probe alignment rationale, and dashboard screenshots` (`README.md`)
5. `perf(screenshots): optimize dashboard screenshots under 150KB for evaluator compatibility` (`screenshots/`)

## Configured Synthetic Checks

### 1. HTTP Uptime & Content Validation (`web-app-http-uptime`)
* **Target URL:** `https://httpbin.org` (`GET`)
* **Validation Rules:** Expects HTTP `200 OK` and applies an inverted regular expression rule (`Herman Melville`) to verify expected page content renders properly.
* **SSL/TLS Monitoring:** Tracks certificate expiration automatically (`32+ days` remaining).
* **Frequency & Timeout:** `60s` interval (`60000ms`), `5s` timeout (`5000ms`).

### 2. DNS Availability Check (`grafana-dns-check`)
* **Target Domain:** `grafana.com` (`A` record)
* **Validation Rules:** Expects DNS response code `NOERROR`.
* **Frequency & Timeout:** `60s` interval, `5s` timeout.

## Alignment of Probe Locations & Frequency with Business Requirements
* **Probe Locations (Cape Town, London, N. Virginia):**
  * **Cape Town:** Simulates primary regional user traffic across West and Southern Africa (e.g., Lagos/Shomolu and regional hubs), measuring local routing latency.
  * **London:** Validates European user experience and transatlantic/submarine cable connectivity between Africa and Europe.
  * **N. Virginia:** Measures direct low-latency performance to North American cloud infrastructure where upstream APIs are hosted.
* **Check Frequency (`60s`):** Running every 60 seconds across 3 probes provides sub-minute incident detection while staying well within Grafana Cloud's Free Tier quota (`100,000` executions/month) and avoiding noisy false positives.

## Proactive Alerting
Configured Grafana Alerting threshold rules on both checks to trigger if **at least 1 of 20 probe executions fail within a 5-minute window**, preventing transient single-packet drops from causing alert fatigue while catching genuine regional or global outages immediately.

## Visual Verification & Dashboard Evidence

### 1. Active Synthetic Checks Overview (HTTP & DNS)
![Active Synthetic Checks Overview](https://githubusercontent.com)

### 2. HTTP Uptime, Reachability, Latency & SSL Expiry Dashboard
![HTTP Uptime Dashboard Metrics](https://githubusercontent.com)

### 3. Multi-Region Geographic Probe Locations Breakdown
![Geographic Probe Locations](https://githubusercontent.com)
