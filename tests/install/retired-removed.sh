# An upgrade removes the commands the tool no longer ships from a brain that has them as its version shipped them.
tool 2.10.0
echo '# /migrate' > tool/.claude/commands/migrate.md
echo '# /sprint' > tool/.claude/commands/sprint.md
tool 2.10.1
installer > /dev/null
rm tool/.claude/commands/migrate.md tool/.claude/commands/sprint.md
tool 3.0.0
installer
ls brain/.claude/commands
