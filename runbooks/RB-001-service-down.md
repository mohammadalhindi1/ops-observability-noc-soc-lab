# RB-001: Nginx Service Down (Critical)

## Trigger
Alert: ServiceDown_Nginx

## Immediate Actions (First 5 minutes)
1) Confirm alert in Grafana/Prometheus.
2) Check container status:
   - `docker ps | grep nginx`
3) Check logs:
   - `docker logs --tail 200 nginx`
4) Try healthcheck:
   - `./scripts/healthcheck.sh http://localhost:8080`

## Mitigation
1) Restart service:
   - `./scripts/restart_service.sh nginx`
2) Verify recovery:
   - `./scripts/healthcheck.sh http://localhost:8080`

## Escalation
If not recovered in 10 minutes:
- Escalate to Network/Platform team with logs + timestamps.

## Post-Incident
- Create incident report (RCA).
- Add prevention action (e.g., restart policy, resource limits).
