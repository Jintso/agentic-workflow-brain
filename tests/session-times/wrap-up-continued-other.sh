# Gap 34: in another session's transcript, the last turn is only the last, even when a task notification started it straight after a /wrap-up: it can be new work, so it keeps its own marks and the times count from it.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec prompt        01:40:00 2
rec skill-wrap-up 01:41:00
rec handoff       01:45:00 /brain/products/p/handoffs/handoff-007.md
rec close         01:46:00 360000
rec notification  02:10:00 3
rec reply         02:10:05
run session-times.sh s1
