# A /wrap-up asked for in plain words and done by hand, its handoff written with a shell command, leaves only the commit every /wrap-up makes, "<slug>: handoff-NNN, <focus>". That commit marks it.
rec prompt  01:00:00 1
rec close   01:30:00 1800000
rec prompt  01:40:00 2
rec commit  01:45:00 "p: handoff-007, the first"
rec close   01:50:00 600000
rec prompt  09:00:00 3
rec close   09:20:00 1200000
rec wrap-up 09:30:00 4
rec reply   09:35:00
run session-times.sh s1
