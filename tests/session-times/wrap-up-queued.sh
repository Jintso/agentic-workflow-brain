# A /wrap-up typed while Claude works is queued into the running turn. That turn began as new work, so it is not the /wrap-up before it run again.
rec prompt  01:00:00 1
rec close   01:30:00 1800000
rec wrap-up 01:40:00 2
rec close   01:46:00 360000
rec prompt  09:00:00 3
rec wrap-up 09:10:00 3
rec reply   09:15:00
run session-times.sh s1
