# Gap 28: a /wrap-up run again straight after one that was interrupted is the same wrap-up, so the times still count from the session's first turn.
rec prompt  01:00:00 1
rec close   01:30:00 1800000
rec wrap-up 01:40:00 2
rec close   01:41:00 60000
rec wrap-up 01:45:00 3
rec reply   01:50:00
run session-times.sh s1
