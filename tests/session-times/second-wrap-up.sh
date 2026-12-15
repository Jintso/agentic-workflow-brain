# Gap 28: a second /wrap-up in one session writes a new handoff, so the times count from the first turn after the earlier /wrap-up. The turns before it belong to the earlier handoff.
rec prompt  01:00:00 1
rec close   01:30:00 1800000
rec wrap-up 01:40:00 2
rec close   01:50:00 600000
rec prompt  05:00:00 3
rec close   05:20:00 1200000
rec wrap-up 05:30:00 4
rec reply   05:35:00
run session-times.sh s1
