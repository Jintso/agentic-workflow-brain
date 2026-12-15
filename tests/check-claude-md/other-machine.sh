# Gap 31: a code location written `path` on `host` is kept on that machine: on any other it isn't checked, and on that one a missing folder is still NO-REPO.
here=$(uname -n)
brain alpha='`~/elsewhere` on `some-other-host`' beta="\`~/gone\` on \`${here%%.*}\`" gamma='`~/alpha` on `some-other-host`, `~/also-gone`'
repo alpha
printf 'See `src/main.rs`.\n' > alpha/CLAUDE.md
run check-claude-md.sh "$ROOT/brain"
