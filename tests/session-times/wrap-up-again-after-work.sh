# A /wrap-up run again after a turn that did new work and ended in one: the walk back goes past the run again, takes in that work, and stops at the /wrap-up before it.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec wrap-up       01:40:00 2
rec close         01:46:00 360000
rec prompt        09:00:00 3
rec skill-wrap-up 09:20:00
rec close         09:21:00 1260000
rec wrap-up       09:30:00 4
rec reply         09:35:00
run session-times.sh s1
