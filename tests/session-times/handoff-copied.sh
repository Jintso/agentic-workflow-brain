# A turn that creates two handoffs in one folder copies them, as an import does: /wrap-up writes one per product. It isn't a /wrap-up.
rec prompt  01:00:00 1
rec handoff 01:05:00 /brain/products/p/handoffs/handoff-001.md
rec handoff 01:05:01 /brain/products/p/handoffs/handoff-002.md
rec close   01:10:00 600000
rec prompt  02:00:00 2
rec close   02:20:00 1200000
rec wrap-up 02:30:00 3
rec reply   02:35:00
run session-times.sh s1
