# A command that writes a test case or a note, with the word commit and a handoff's subject in quotes after it, commits nothing, so it marks no /wrap-up. The times count from the session's first turn.
rec prompt  01:00:00 1
rec doc     01:05:00 'rec commit  01:45:00 \"p: handoff-007, the first\"'
rec doc     01:06:00 'The git log shows the commit, \"p: handoff-007, the first\".'
rec doc     01:07:00 'The mark is a commit -m with \"p: handoff-007, the first\".'
rec close   01:30:00 1800000
rec prompt  01:40:00 2
rec close   01:50:00 600000
rec wrap-up 02:00:00 3
rec reply   02:05:00
run session-times.sh s1
