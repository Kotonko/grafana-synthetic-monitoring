# Proactive Uptime Monitoring with Grafana Cloud Synthetic Monitoring

## Overview
This project implements black-box synthetic monitoring using **Grafana Cloud Synthetic Monitoring** to proactively track external availability, latency, DNS resolution, and SSL/TLS certificate health from globally distributed probe locations.

## Project Structure
* `README.md` - Configuration summary, user-base alignment rationale, and alerting documentation
* `terraform/versions.tf` - Terraform Grafana provider configuration
* `terraform/variables.tf` - Parameterized variables for stack URLs, tokens, frequency, and timeouts
* `terraform/checks.tf` - Declarative definitions for HTTP (`web-app-http-uptime`) and DNS (`grafana-dns-check`) checks
* `private-probe/docker-compose.yml` - Docker Compose manifest for deploying a self-hosted private probe agent
* `screenshots/` - Grafana Cloud dashboard screenshots displaying active checks, 100% uptime, latency trends, and SSL status

## Configured Synthetic Checks

### 1. HTTP Uptime & Content Validation (`web-app-http-uptime`)
* **Target URL:** `https://httpbin.org` (`GET`)
* **Validation Rules:** Expects HTTP `200 OK` and applies an inverted regular expression rule (`Herman Melville`) to verify expected page content renders properly.
* **SSL/TLS Monitoring:** Tracks certificate expiration automatically.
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
* **Check Frequency (`60s`):** Running every 60 seconds across 3 probes executes `3 checks/min * 60 min * 24 hrs * 30 days = 129,600` (or `~43,200` per single check), providing sub-minute incident detection while staying well within Grafana Cloud's Free Tier quota (`100,000` executions/month) and avoiding noisy false positives.

## Proactive Alerting
Configured Grafana Alerting threshold rules on both checks to trigger if **at least 1 of 20 probe executions fail within a 5-minute window**, preventing transient single-packet drops from causing alert fatigue while catching genuine regional or global outages immediately.

## Visual Verification & Dashboard Evidence

### 1. Active Synthetic Checks Overview (HTTP & DNS)
![Active Synthetic Checks Overview](screenshots/01-grafana-evidence.png)

### 2. HTTP Uptime, Reachability, Latency & SSL Expiry Dashboard
![HTTP Uptime Dashboard Metrics](screenshots/02-grafana-evidence.png)

### 3. Multi-Region Geographic Probe Locations Breakdown
![Geographic Probe Locations](screenshots/03-grafana-evidence.png)
