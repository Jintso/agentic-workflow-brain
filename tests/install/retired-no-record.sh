# With no version recorded, nothing shows whose a command the tool no longer ships is: it stays, and the installer says so.
tool 2.10.0
echo '# /sprint' > tool/.claude/commands/sprint.md
tool 2.10.1
installer > /dev/null
rm tool/.claude/commands/sprint.md brain/.claude/brain-version
tool 3.0.0
installer | grep -E '/(migrate|sprint) ' || echo 'no word on either'
ls brain/.claude/commands
