# ops-observability-noc-soc-lab

A hands-on NOC/SOC-style Operations lab that simulates real-world **monitoring, alerting, log aggregation, incident response, and root cause analysis (RCA)** using a modern observability stack.

---

## Business Purpose

Modern production environments require early detection of service failures, fast troubleshooting, clear incident workflows, and strong prevention mechanisms.  
This project simulates a real Operations environment where services may degrade or fail, triggering alerts, requiring runbooks, and producing documented RCAs.

The lab is designed to demonstrate **how an Operations Engineer thinks**, not just which tools they use.

---

## Technology Stack

- **Prometheus** – Metrics collection and alert rule evaluation  
- **Grafana** – Dashboards for metrics and logs  
- **Alertmanager** – Alert routing and grouping  
- **Loki** – Log storage and indexing  
- **Promtail** – Log shipping from Docker containers  
- **Node Exporter** – Host-level metrics (CPU, RAM, Disk)  
- **Nginx** – Example service to monitor and troubleshoot  
- **Docker Compose** – Environment orchestration  

---

## Architecture Overview

- Node Exporter and Nginx Exporter expose system and service metrics.
- Prometheus scrapes metrics and evaluates alert rules.
- Alertmanager receives alerts and manages notification workflows.
- Promtail collects container logs and forwards them to Loki.
- Grafana visualizes metrics, logs, and alert states for troubleshooting.
- Nginx represents a production service that may fail or degrade.

---

## Repository Structure
```
ops-observability-noc-soc-lab/
├── docker-compose.yml
├── prometheus/
│ ├── prometheus.yml
│ └── rules/
│ └── alerts.yml
├── alertmanager/
│ └── alertmanager.yml
├── loki/
│ └── loki-config.yml
├── promtail/
│ └── promtail-config.yml
├── grafana/
│ ├── provisioning/
│ │ ├── datasources/
│ │ └── dashboards/
│ └── dashboards/
├── scripts/
│ ├── healthcheck.sh
│ ├── restart_service.sh
│ ├── generate_load.sh
│ ├── fill_disk.sh
│ └── break_dns.sh
├── runbooks/
│ ├── RB-001-service-down.md
│ ├── RB-002-high-cpu.md
│ ├── RB-003-disk-usage.md
│ ├── RB-004-dns-failure.md
│ └── RB-005-5xx-spike.md
└── incidents/
├── INC-001-service-down.md
├── INC-002-high-cpu.md
├── INC-003-disk-full.md
├── INC-004-dns-failure.md
└── INC-005-5xx-spike.md

```

---
## Quick Start

```bash
docker compose up -d
```

Access Points
Nginx: http://localhost:8080
Prometheus: http://localhost:9090
Alertmanager: http://localhost:9093
Grafana: http://localhost:3000
 (admin / admin)

Operational Workflow (How Incidents Are Handled)
Detection – Alert fired by Prometheus
Validation – Confirm impact via health checks and dashboards
Investigation – Inspect logs and metrics in Grafana
Mitigation – Restart service, clean resources, or rollback changes
Recovery – Verify service restoration
Documentation – Write incident report and RCA
Prevention – Implement controls to avoid recurrence
Incident Simulations Included

Each incident contains a full RCA document:
INC-001 – Nginx service down
INC-002 – High CPU usage
INC-003 – Disk usage high / disk full
INC-004 – DNS resolution failure
INC-005 – HTTP 5xx error spike

Each incident includes:
What happened
Impact
Timeline
Root Cause Analysis (RCA)
Fix
Prevention

Runbooks
Runbooks provide step-by-step actions for on-call engineers when alerts fire, including:
Immediate checks
Mitigation steps
Escalation criteria
Post-incident actions
See the runbooks/ directory.

Automation Scripts
healthcheck.sh – Validates service availability
restart_service.sh – Restarts failed services
generate_load.sh – Simulates CPU pressure
fill_disk.sh – Simulates disk exhaustion
break_dns.sh – Simulates DNS failure
These scripts are used to trigger incidents and practice response.

What This Project Demonstrates
Monitoring vs Logging and how to use both together
Alert design (thresholds, duration, severity)
Incident response workflows
Root Cause Analysis (RCA) writing
Operational thinking and escalation
Preventive engineering practices

Interview Readiness
After completing this lab, I can confidently explain:
How incidents are detected and handled
How alerts are tuned to reduce noise
How logs and metrics are correlated
How RCAs are written and used for prevention
How Operations teams maintain service reliability

---

## Author

**Mohammad Alhindi**  
Cloud Computing Graduate | NOC / SOC / DevOps Enthusiast  

- GitHub: https://github.com/mohammadalhindi1
- LinkedIn: www.linkedin.com/in/mohammad-alhendi13
