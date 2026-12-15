# Gap 27: a transcript can open long before its first turn, with a file-history snapshot of the day before, or a /clear left standing. The session starts at its first turn.
rec snapshot 01:00:00
rec clear    02:00:00
rec prompt   09:00:00 1
rec close    09:10:00 600000
rec prompt   09:20:00 2
rec close    09:30:00 600000
run session-times.sh s1
