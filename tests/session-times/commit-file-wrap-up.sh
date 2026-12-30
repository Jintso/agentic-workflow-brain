# The commit that marks a /wrap-up done by hand, with its message written to a file first: a file that begins with the subject.
rec prompt       01:00:00 1
rec close        01:30:00 1800000
rec prompt       01:40:00 2
rec message-file 01:45:00 "p: handoff-007, the first"
rec close        01:50:00 600000
rec prompt       09:00:00 3
rec close        09:20:00 1200000
rec wrap-up      09:30:00 4
rec reply        09:35:00
run session-times.sh s1
