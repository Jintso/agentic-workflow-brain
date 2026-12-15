# Gap 27: one idle wait, up to the turn still running, is given with its start and end.
rec prompt 01:00:00 1
rec close  01:10:00 600000
rec prompt 12:10:00 2
rec reply  12:15:00
run session-times.sh s1
