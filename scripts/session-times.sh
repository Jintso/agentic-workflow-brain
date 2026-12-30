#!/usr/bin/env bash
# session-times.sh — A Claude Code session's start, end and duration, read from its transcript.
#
# Times in the brain are measured, never estimated (CLAUDE.md, Organisation-Wide
# Conventions). This prints:
#
#   Start     the session's first turn. A transcript can open long before it: a
#             file-history snapshot carries an older timestamp nested in it, and a
#             /clear opens a transcript that may sit for days before its first prompt.
#             After an earlier /wrap-up in the same session, the first turn after it:
#             a second /wrap-up writes a new handoff, and the turns before belong to
#             the first. A /wrap-up run again straight after one is the same wrap-up:
#             its turn began as one, typed or going on from it (below). A turn that
#             began as new work and ended in a /wrap-up is a wrap-up of its own.
#             A turn is a /wrap-up if its prompt is the slash command, if Claude
#             started it with the Skill tool, or if Claude committed or created a
#             handoff in it: the marks a /wrap-up leaves, also one asked for in
#             plain words or run inside another skill's turn. In the session
#             running this shell, a running turn that a task notification or a
#             peer's message started, not a prompt, is a /wrap-up too: a /wrap-up
#             that waits on a run or an agent goes on in the turn the
#             notification starts, and runs this script again before it leaves
#             any mark. A running turn that a prompt started is new work, even
#             straight after a /wrap-up.
#             A transcript with no turn records starts at its first record.
#   End       the clock now, for the session running this shell; for any other
#             session, its transcript's last record
#   Duration  End minus Start, wall clock
#   Turns     the time inside Claude's turns, as the union of their intervals.
#             A turn runs from its first record (the prompt, or the agent's or
#             peer's message that started it, marked turnOrigin) to the
#             turn_duration record that closes it, or, where none does before
#             the next turn starts, to its last record before that start: a
#             headless session (claude -p) writes no closing records. The last
#             turn with no closing record, such as the one running this script,
#             counts up to End, and the line says so. It includes a turn's waits
#             on agents or on the user's answer, so it isn't pure working time.
#             turn_duration's own durationMs counts only where no turnOrigin
#             record comes before it (a transcript older than that field): it
#             can count from an earlier turn's start. One turn of four minutes
#             recorded 547, back to a prompt nine hours before it.
#   Idle      the waits of an hour or more between two turns: their total, how
#             many, and the longest, with its start and end. Left out when none
#   Since     the end of the earlier /wrap-up the Start follows, if any
#   Handoff   the same as one line for a handoff's **Time:** field
#
# Usage:
#   scripts/session-times.sh                # the session running this shell
#   scripts/session-times.sh <session-id>   # any session on this machine
#
# It reads Claude Code's local transcript, <config dir>/projects/<project>/<id>.jsonl.
# That format isn't a public interface: if a Claude Code update changes it and this
# prints nothing, a handoff writes `not recorded`.
#
# Exit status: 0 printed, 1 no session id, no transcript for it, or no GNU date.
# Needs only bash, find, grep, cut, paste, sort, wc, awk, and GNU date (for -d and
# -f): on macOS, `gdate` from coreutils (brew install coreutils).

set -u

DATE='date'
if ! date -d @0 +%s >/dev/null 2>&1; then
  if command -v gdate >/dev/null 2>&1; then
    DATE=gdate
  else
    echo "Needs GNU date: on macOS, brew install coreutils for gdate." >&2
    exit 1
  fi
fi

id="${1:-${CLAUDE_CODE_SESSION_ID:-}}"
if [ -z "$id" ]; then
  echo "No session id: pass one, or run this inside Claude Code (CLAUDE_CODE_SESSION_ID)." >&2
  exit 1
fi

projects="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/projects"
transcript=$(find "$projects" -maxdepth 2 -name "$id.jsonl" 2>/dev/null | head -n 1)
if [ -z "$transcript" ]; then
  echo "No transcript for session $id under $projects." >&2
  exit 1
fi

# The fallback Start, for a transcript with no turn records: its first record that
# isn't a file-history snapshot, whose nested timestamp can be a day older.
first=$(grep -v '^{"type":"file-history-snapshot"' "$transcript" | grep -o -m 1 '"timestamp":"[^"]*"' \
  | head -n 1 | cut -d'"' -f4)
if [ -z "$first" ]; then
  echo "No timestamp in $transcript." >&2
  exit 1
fi

first_s=$("$DATE" -d "$first" +%s)
own=0
if [ "$id" = "${CLAUDE_CODE_SESSION_ID:-}" ]; then own=1; fi
if [ "$own" = 1 ]; then
  end_s=$("$DATE" +%s)
else  # a past session, or one running elsewhere: the clock now would be the wrong end
  # Its last record, leaving out the file-history snapshots Claude Code writes after the
  # conversation's last message, sometimes minutes later.
  last=$(grep -v '^{"type":"file-history-snapshot"' "$transcript" | grep -o '"timestamp":"[^"]*"' \
    | cut -d'"' -f4 | sort | tail -n 1)
  end_s=$("$DATE" -d "$last" +%s)
fi

# Every record with a timestamp, in the transcript's order, as its kind, a value, a
# /wrap-up flag and its time: O starts a turn (turnOrigin, with its turnIndex), flagged
# 1 when its prompt is the slash command /wrap-up, and n when no prompt started it but
# a task notification or a peer's message, S is Claude starting /wrap-up with
# the Skill tool, which flags the turn it is in, H is a handoff-NNN.md that Claude's
# Write created, with its folder, M is Claude committing a handoff with the subject
# /wrap-up gives it, "<slug>: handoff-NNN, <focus>", in a git commit command or in a
# file that holds the message, not in a command that only writes that subject down,
# C closes a turn (turn_duration, with durationMs), R is any other.
# M flags its turn, and so does what is added to a handoff later and committed under its
# subject. H flags its turn too, unless the turn created two handoffs in one folder:
# /wrap-up writes one per product and one for the brain, so that is a copy, such as an
# import's. A handoff written by a shell command (cat >) leaves no H, only its commit. Left
# out are the file-history snapshots, as for End, and the queue-operations a prompt
# writes as it is queued: for a headless prompt that is just before its own turn
# starts. A compaction's summary is an R: it copies the turnOrigin, turnIndex and
# timestamp of a turn long closed, and would open that turn again.
# A turn's later records (a message queued into it) carry the same turnIndex, so it
# starts at the first. A closing record closes the open turn; one with no open turn
# falls back to [its timestamp - durationMs, its timestamp]. A turn still open when
# another starts ends at the last record before that start: a headless session
# (claude -p) writes no closing records, and an interrupted turn may have none.
# Turns can still overlap, so the time inside them is the union of the intervals.
records=$(grep -v -e '^{"type":"file-history-snapshot"' -e '^{"type":"queue-operation"' "$transcript" \
  | awk 'function commits(l) {  # the quotes and newlines of a call are escaped in its JSON
           if (match(l, /"name":"Bash","input":/)) return match(l, /git [^;|&]*commit -[^;|&]*(\\"|'"'"'|\\n)[a-z0-9][a-z0-9._-]*: handoff-[0-9]+,/)
           if (match(l, /"name":"REPL","input":/)) return index(l, "commit") && match(l, /(\\"|'"'"'|[^\\]`)[a-z0-9][a-z0-9._-]*: handoff-[0-9]+,/)
           return match(l, /"name":"Write","input":\{.*"content":"[a-z0-9][a-z0-9._-]*: handoff-[0-9]+,/)
         }
         match($0, /"timestamp":"[^"]*"/) {
           t = substr($0, RSTART + 13, RLENGTH - 14); k = "R"; v = "-"; w = 0
           if (index($0, "\"subtype\":\"turn_duration\"")) {
             k = "C"; v = match($0, /"durationMs":[0-9]+/) ? substr($0, RSTART + 13, RLENGTH - 13) : 0
           } else if (index($0, "\"turnOrigin\"") && !index($0, "\"isCompactSummary\":true")) {
             k = "O"; if (match($0, /"turnIndex":[0-9]+/)) v = substr($0, RSTART + 12, RLENGTH - 12)
             if (index($0, "<command-name>/wrap-up</command-name>")) w = 1
             else if (match($0, /"turnOrigin":"(task_notification|peer)"/)) w = "n"
           } else if (match($0, /"name":"Skill","input":\{"skill":"([^"]*:)?wrap-up"/)) {
             k = "S"
           } else if (index($0, "\"type\":\"tool_use\"") && index($0, ": handoff-") && commits($0)) {
             k = "M"
           } else if (match($0, /"toolUseResult":\{"type":"create","filePath":"[^"]*\/handoffs\/handoff-[0-9]+\.md"/)) {
             k = "H"; v = substr($0, RSTART, RLENGTH); sub(/^.*"filePath":"/, "", v)
             sub(/\/handoff-[0-9]+\.md"$/, "", v); gsub(/[[:space:]]/, "_", v)
           }
           print k "\t" v "\t" w "\t" t
         }')
start_s=$first_s
turns=0
turn_s=0
running=0
since=""
idle=""
if [ -n "$records" ]; then
  # One line per turn: its start, its end, its /wrap-up flag, and "running" for a last
  # turn with no closing record, sorted by start. The flag is 0 for no /wrap-up, 1 for
  # new work that ended in one, and 2 for a turn that is only a /wrap-up: it began with
  # the slash command, or a task notification or a peer's message started it and Claude
  # did not start a /wrap-up of its own there with the Skill tool. A /wrap-up queued
  # into a turn at work leaves it at 1. In the session running this shell,
  # the running turn is the one running this script. When a task notification or a
  # peer's message started it, it is a /wrap-up that went on after waiting on a run or
  # an agent, so it is flagged. In another session's transcript the last turn is only
  # the last, and can be new work: it keeps its own marks.
  intervals=$(paste <(cut -f1-3 <<<"$records") <(cut -f4 <<<"$records" | "$DATE" -f - +%s.%3N) \
    | awk -v end="$end_s" -v own="$own" '
        function emit(s, e, tag) { printf "%.3f %.3f %d%s\n", s, e, (wr || (hk[tk] && !hx[tk])) ? 1 + wo : 0, tag }
        $1 == "O" { if (open && ($2 == "-" || $2 != cur)) { emit(start, last, ""); open = 0 }
                    if ($2 == "-") { start = $4; wr = ($3 == 1); wn = ($3 == "n"); wo = (wr || wn); tk = "r" NR }
                    else { if (!($2 in first)) { first[$2] = $4; fw[$2] = 0; fn[$2] = ($3 == "n"); fo[$2] = ($3 == 1 || $3 == "n") }
                           if ($3 == 1) fw[$2] = 1
                           start = first[$2]; wr = fw[$2]; wn = fn[$2]; wo = fo[$2]; tk = $2 }
                    cur = $2; open = 1 }
        $1 == "S" { if (open) { wr = 1; if (wn) wo = 0; if (cur != "-") { fw[cur] = 1; fo[cur] = wo } } }
        $1 == "M" { if (open) { wr = 1; if (cur != "-") fw[cur] = 1 } }
        $1 == "H" { if (open) { if (++hn[tk, $2] == 1) hk[tk] = 1; else hx[tk] = 1 } }
        $1 == "C" { if (open) emit(start, $4, ""); else { wr = 0; wo = 0; tk = ""; emit($4 - $2 / 1000, $4, "") }
                    open = 0 }
                  { if ($4 > last) last = $4 }
        END       { if (open) { if (own && wn) wr = 1; emit(start, end, " running") } }' | sort -n)
  # The window: from the first turn after the /wrap-up before this one, and the end of
  # that /wrap-up, or "-". Walking back from the last turn, first over the /wrap-up at
  # the end: this run, and each turn before it that the later one only ran again. A
  # turn of new work that ended in a /wrap-up is the first of its own. Then over the
  # work since the /wrap-up before.
  read -r window_s since_s < <(awk 'NF { n++; s[n] = $1; e[n] = $2; w[n] = $3 }
      END { if (!n) exit
            i = n; while (i >= 1 && w[i]) if (w[i--] == 1) break
            while (i >= 1 && !w[i]) i--
            printf "%.3f %s\n", s[i + 1], (i ? sprintf("%.3f", e[i]) : "-") }' <<<"$intervals")
  if [ -n "${window_s:-}" ]; then
    intervals=$(awk -v ws="$window_s" 'NF && $1 >= ws' <<<"$intervals")
    if grep -q '^O' <<<"$records" && [ "${window_s%.*}" -gt "$start_s" ]; then start_s=${window_s%.*}; fi
    if [ "$since_s" != "-" ]; then since=${since_s%.*}; fi
  fi
  case "$intervals" in *running) running=1 ;; esac
  turns=$(awk 'NF && $4 != "running" { n++ } END { print n + 0 }' <<<"$intervals")
  union=$(awk 'NF == 0 { next }
               !seen++ { s = $1; e = $2; next }
               $1 > e { print s, e; s = $1; e = $2; next }
               $2 > e { e = $2 }
               END { if (seen) print s, e }' <<<"$intervals")
  turn_s=$(awk '{ t += $2 - $1 } END { printf "%d\n", t }' <<<"$union")
  # The waits of an hour or more between turns: how many, their total, the longest,
  # and its start and end.
  idle=$(awk 'NR > 1 && $1 - pe >= 3600 { n++; t += $1 - pe; if ($1 - pe > best) { best = $1 - pe; bs = pe; be = $1 } }
              { pe = $2 }
              END { if (n) printf "%d %d %d %d %d\n", n, t, best, bs, be }' <<<"$union")
fi

span() {  # seconds -> "2 h 05 min" or "45 min"
  local m=$(( $1 / 60 ))
  if [ "$m" -ge 60 ]; then printf '%d h %02d min' $(( m / 60 )) $(( m % 60 )); else printf '%d min' "$m"; fi
}

at() { "$DATE" -d "@$1" '+%F %T %Z'; }
start=$(at "$start_s")
end=$(at "$end_s")
duration=$(span $(( end_s - start_s )))
in_turns=$(span "$turn_s")

if [ "$turns" = 1 ]; then counted="1 turn"; else counted="$turns turns"; fi

echo "Start:    $start"
echo "End:      $end"
echo "Duration: $duration"
if [ "$running" = 1 ]; then
  if [ "$own" = 1 ]; then upto="the clock"; else upto="its last record"; fi
  if [ "$turns" = 0 ]; then  # the session's first turn
    echo "Turns:    $in_turns inside the running turn, counted up to $upto"
    handoff="$in_turns of it inside Claude's running turn"
  else
    echo "Turns:    $in_turns inside ${counted/turn/completed turn} and the running one, counted up to $upto"
    handoff="$in_turns of it inside Claude's $counted and the running one"
  fi
else
  echo "Turns:    $in_turns inside ${counted/turn/completed turn}"
  handoff="$in_turns of it inside Claude's $counted"
fi
if [ -n "$idle" ]; then
  read -r waits idle_s longest_s from_s to_s <<<"$idle"
  if [ "$waits" = 1 ]; then
    echo "Idle:     $(span "$idle_s"), from $(at "$from_s") to $(at "$to_s")"
    handoff="$handoff, and $(span "$idle_s") idle, from $(at "$from_s") to $(at "$to_s")"
  else
    echo "Idle:     $(span "$idle_s") in $waits waits of an hour or more, the longest $(span "$longest_s") from $(at "$from_s") to $(at "$to_s")"
    handoff="$handoff, and $(span "$idle_s") idle in $waits waits of an hour or more, the longest from $(at "$from_s") to $(at "$to_s")"
  fi
fi
if [ -n "$since" ]; then
  echo "Since:    the /wrap-up that ended at $(at "$since"): the turns before it belong to its handoff"
  handoff="$handoff, since the \`/wrap-up\` that ended at $(at "$since")"
fi
echo "Handoff:  **Time:** $start → $end: $duration, $handoff (\`scripts/session-times.sh\`)"
