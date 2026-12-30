# Results that come in after a /wrap-up are added to its handoff in the turn their notification starts, and committed under the same subject. That turn belongs to the /wrap-up, so the next one counts from the turn after it.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec wrap-up       01:40:00 2
rec commit        01:45:00 "p: handoff-007, the first"
rec close         01:46:00 360000
rec notification  02:10:00 3
rec commit        02:11:00 "p: handoff-007, the CI results"
rec close         02:12:00 120000
rec prompt        09:00:00 4
rec skill-wrap-up 09:05:00
rec reply         09:06:00
run session-times.sh s1
