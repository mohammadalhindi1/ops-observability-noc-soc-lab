# INC-005: 5xx Spike Detected

## What happened
Nginx started returning 5xx responses > 1/sec.

## Impact
User requests failed; customer complaints increased.

## Timeline
- 14:05 Alert fired: Nginx5xxSpike
- 14:06 Checked Nginx logs in Loki
- 14:07 Identified misrouting/upstream failure (simulated concept)
- 14:10 Rolled back config change / restarted (lab sim)
- 14:12 Error rate dropped; incident resolved

## RCA
Root cause: Bad change / upstream dependency failure (simulated).

## Fix
Rollback/restart and validate.

## Prevention
- Change management + approvals
- Canary deploy for config changes
- Better upstream health checks
