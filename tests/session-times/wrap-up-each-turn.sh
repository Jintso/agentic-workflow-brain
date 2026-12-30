# Two prompts in a row that each brought new work and ended in their own /wrap-up are two wrap-ups: during the second, the times count from its own turn, not from the work before the first.
rec prompt        01:00:00 1
rec close         01:30:00 1800000
rec prompt        01:40:00 2
rec skill-wrap-up 02:00:00
rec handoff       02:05:00 /brain/products/p/handoffs/handoff-007.md
rec close         02:06:00 1560000
rec prompt        09:00:00 3
rec skill-wrap-up 09:05:00
clock 09:05:10
run session-times.sh
