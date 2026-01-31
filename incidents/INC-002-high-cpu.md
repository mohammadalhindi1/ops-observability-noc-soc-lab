# INC-002: High CPU Usage

## What happened
CPU usage exceeded 85% for more than 2 minutes.

## Impact
Slower response time and risk of service degradation.

## Timeline
- 11:10 Alert fired: HighCPU
- 11:11 Checked `top/htop`
- 11:12 Identified stress process (simulated load)
- 11:13 Stopped load
- 11:15 CPU back to normal

## RCA
Root cause: Resource exhaustion due to unbounded workload (simulated).

## Fix
Stopped the high CPU process.

## Prevention
- Resource limits for containers.
- Autoscaling policy (in real env).
- Rate limiting + alert tuning.
