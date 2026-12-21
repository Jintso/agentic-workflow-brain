# A command the tool no longer ships stays in the brain when the user changed it, and a later one of their own by that name stays without a word.
tool 2.10.0
echo '# /migrate' > tool/.claude/commands/migrate.md
echo '# /sprint' > tool/.claude/commands/sprint.md
tool 2.10.1
installer > /dev/null
echo 'Plan four days, not five.' >> brain/.claude/commands/sprint.md
rm tool/.claude/commands/migrate.md tool/.claude/commands/sprint.md
tool 3.0.0
installer | grep -E '/(migrate|sprint) ' || echo 'no word on either'
echo '# /migrate, my own' > brain/.claude/commands/migrate.md
tool 3.0.1
echo '--- the next upgrade'
installer | grep -E '/(migrate|sprint) ' || echo 'no word on either'
cat brain/.claude/commands/migrate.md brain/.claude/commands/sprint.md
