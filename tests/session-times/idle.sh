# Gap 27: a wait of an hour or more between two turns is idle time, given with its total, its count and the longest one. A shorter wait isn't.
rec prompt 01:00:00 1
rec close  01:10:00 600000
rec prompt 01:50:00 2
rec close  02:00:00 600000
rec prompt 04:00:00 3
rec close  04:10:00 600000
rec prompt 09:10:00 4
rec close  09:20:00 600000
run session-times.sh s1
