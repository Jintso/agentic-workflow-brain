# A /wrap-up asked for in plain words and followed from a skill already loaded, or run inside another skill's turn, leaves neither the typed command nor a Skill call. The handoffs it creates mark it: one for a product and one for the brain.
rec prompt  01:00:00 1
rec close   01:30:00 1800000
rec prompt  01:40:00 2
rec handoff 01:45:00 /brain/products/p/handoffs/handoff-007.md
rec handoff 01:46:00 /brain/company/handoffs/handoff-003.md
rec close   01:50:00 600000
rec prompt  09:00:00 3
rec close   09:20:00 1200000
rec prompt  09:30:00 4
rec reply   09:35:00
run session-times.sh s1
