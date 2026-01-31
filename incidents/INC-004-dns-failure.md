# INC-004: DNS Failure

## What happened
Service experienced DNS resolution failures (simulated by breaking resolv.conf inside container).

## Impact
Outbound calls / package fetches / upstream dependencies fail.

## Timeline
- 13:20 Reported issue (errors in logs)
- 13:22 Checked logs in Loki (DNS errors)
- 13:25 Checked /etc/resolv.conf inside container
- 13:26 Restored DNS
- 13:28 Service stabilized

## RCA
Root cause: Misconfigured DNS resolver (simulated).

## Fix
Restored valid nameserver configuration.

## Prevention
- Immutable container images (avoid runtime edits)
- Config management for resolv.conf in production
- Add DNS checks in health probes
