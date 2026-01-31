# INC-001: Nginx Service Down

## What happened
Nginx container stopped, causing the service to become unreachable.

## Impact
Users could not access the web service (HTTP 5xx / connection refused).

## Timeline
- 10:02 Alert fired: ServiceDown_Nginx
- 10:03 Checked `docker ps` - nginx not running
- 10:04 Reviewed logs
- 10:05 Restarted nginx
- 10:06 Service restored

## RCA (Root Cause Analysis)
Root cause: Nginx container exited unexpectedly (simulated). No restart policy in place.

## Fix
Restarted the container and verified service health.

## Prevention
- Add restart policy to critical services.
- Add readiness/healthcheck.
- Track exit codes and container restarts in dashboards.
