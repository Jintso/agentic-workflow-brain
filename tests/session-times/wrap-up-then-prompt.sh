# Gap 34: in the session running this shell, a running turn that a prompt started is new work, even straight after a /wrap-up: the times count from it, since that /wrap-up.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec prompt        01:40:00 2
rec skill-wrap-up 01:41:00
rec handoff       01:45:00 /brain/products/p/handoffs/handoff-007.md
rec close         01:46:00 360000
rec prompt        02:10:00 3
rec reply         02:10:05
clock 02:10:10
run session-times.sh
