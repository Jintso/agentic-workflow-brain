# Gap 35: a compaction's summary copies an earlier turn's turnOrigin, turnIndex and start. It doesn't open that turn again, so the running turn stays the last, the earlier turn keeps its end, and the wait between them is still idle.
rec prompt  01:00:00 1
rec close   01:10:00 600000
rec prompt  02:30:00 2
rec close   02:35:00 300000
rec prompt  03:00:00 3
rec compact 01:00:00 1
rec reply   03:20:00
run session-times.sh s1
