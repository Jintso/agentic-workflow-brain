# What only names a handoff's commit is not a /wrap-up: a commit that mentions the handoff later in its subject, the commit seen in git log, and a document or an Edit that quotes it. The times count from the session's first turn.
rec prompt  01:00:00 1
rec commit  01:05:00 "p: Step 1.2 done, see handoff-007, the first"
rec doc     01:06:00 'The test pushed one commit, `p: handoff-007, the first`.'
rec edit    01:07:00 'It pushed one commit, `p: handoff-007, the first`.'
rec close   01:30:00 1800000
rec prompt  01:40:00 2
rec log     01:45:00 "p: handoff-007, the first"
rec close   01:50:00 600000
rec wrap-up 02:00:00 3
rec reply   02:05:00
run session-times.sh s1
