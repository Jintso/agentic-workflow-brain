# Gap 34: a /wrap-up that waits on a run goes on in the turn the run's task notification starts, and runs the script again there before it leaves a mark. In the session running this shell, that turn is the same wrap-up, so the times still count from the session's first turn.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec prompt        01:40:00 2
rec skill-wrap-up 01:41:00
rec handoff       01:45:00 /brain/products/p/handoffs/handoff-007.md
rec close         01:46:00 360000
rec notification  02:10:00 3
rec reply         02:10:05
clock 02:10:10
run session-times.sh
