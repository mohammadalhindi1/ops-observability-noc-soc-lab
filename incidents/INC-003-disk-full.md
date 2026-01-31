# INC-003: Disk Usage High / Disk Full

## What happened
Disk usage exceeded 90% and kept increasing.

## Impact
Risk of log writes failing, services crashing, deployment failures.

## Timeline
- 12:01 Alert fired: DiskUsageHigh
- 12:02 Checked `df -h`
- 12:03 Located large file in /tmp (simulated bigfile)
- 12:05 Removed file and validated free space
- 12:06 Alert resolved

## RCA
Root cause: Uncontrolled disk growth due to large temporary file (simulated).

## Fix
Removed large file and confirmed disk space recovered.

## Prevention
- Log rotation policy
- Disk cleanup job (cron)
- Alerts at 80% and 90%
