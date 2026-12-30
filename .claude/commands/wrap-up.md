# /wrap-up — End Session With Full Continuity

You are wrapping up the current working session. Capture everything that happened so the next session starts with zero context loss.

## Brain Root

Every brain path in this command (`BRAIN-INDEX.md`, `products/...`, `templates/...`, `scripts/...`) is relative to the **brain root**, not to the working directory. The brain root is the directory that holds both `BRAIN-INDEX.md` and `products/`: either the working directory or one attached with `--add-dir`. Find it first. If no such directory is available, stop and tell the user to attach the brain with `claude --add-dir /path/to/brain`. If the brain's `CLAUDE.md` is not in context, read it from the brain root. Run the link checker as `<brain root>/scripts/check-links.sh <brain root>`.

## Step 1: Session Audit

Review this conversation. If it ran `/wrap-up` before, this run covers only the work since then and writes a new handoff (Step 3). Identify:
- Which product(s) were worked on. Usually one. If several, repeat Steps 2–4 for each.
- Brain-level work: changes no product owns, such as `company/`, `templates/`, the brain's `CLAUDE.md`, its installed commands and scripts, its git or GitHub setup, or repairs across several products. The status lines Step 2 replaces don't count. If there was any, Step 3 writes the brain's handoff as well.
- Files created or modified, in the brain and in code
- Decisions made and their rationale. Quote the user from `scripts/user-words.sh`, which prints every message they sent this session and every answer they gave to a question, word for word from the transcript: a compaction may have reworded what this conversation still shows. If it prints nothing, quote from the conversation and say so.
- Problems encountered and how they were solved
- Open questions or unresolved issues
- Anything the user said they want to do next

## Step 2: Update Brain Files (per product)

### Execution plan — `products/<slug>/Execution-Plan.md`
- Mark completed steps `completed`
- Mark partially done steps `in_progress` with a note on what remains
- Mark new blockers `blocked` with the reason
- Check off completed tasks inside steps
- Add steps that emerged during the session
- When a phase's last step completes, move the whole phase to `Execution-Plan-Archive.md` and leave its one-line entry (`CLAUDE.md`, *Execution Plan Format*). A product without the archive gets one as `/add-product` Phase 2 creates it, listed under *Quick Links*
- Don't add a paragraph about the session: the handoff is its record

### What names a step outside the plan
A step, phase or milestone that started, closed or was dropped in this session is named outside the plan too. Search `features/`, `MVP-Scope.md`, `Feature-Priorities.md` and `User-Stories.md` for the step's number and the phase's name, and for `Phases`: a line such as "Phases 8, 10 and 11 are the current ones" names Phase 10, and a search for `Phase 10` misses it. Bring what you find level with the plan:
- **Its spec in `features/`.** A step belongs to a spec when its `**Spec:**` line links it, or when a task in the spec names the step. Check off the spec's tasks the step finished. Set the spec's **Status:** to `in_progress` once a step of it has started, and to `completed` once all its steps are `completed` and no task is open. A task that still waits, for the user's check for example, keeps it `in_progress`.
- **`MVP-Scope.md`.** A milestone that was reached says so, with its date, and is no longer called the next one. The next one is the one *Current Status* names, or none is chosen.
- **`Feature-Priorities.md`.** An item whose first step started says it is in progress, with its step or phase, and nothing there calls it not started. A finished one says it is done, with its step, and nothing there calls it left.
- **`User-Stories.md`.** Read its stories too, since one may give its state without naming a step. A story the session's work made possible is no longer called planned, and one it ended is no longer called current. A story that gives no state stays as it is.

Only what this session changed: `/sync` looks for older leftovers.

### Department files
Update whatever the session made outdated:
- Architecture decisions → `engineering/Architecture.md`, plus a new ADR in `engineering/adr/` (from `templates/ADR-Template.md`, listed in `engineering/adr/README.md`)
- New or rescoped features → `Feature-Priorities.md`, `MVP-Scope.md`, `User-Stories.md`, or the spec in `features/`
- Stack changes → `engineering/Tech-Stack.md`
- New conventions → `engineering/Conventions.md`
- Infra, CI/CD, monitoring → the matching file in `operations/`

### Product status
Replace these, never append to them. They hold the present only (`CLAUDE.md`, *File Conventions*, *Content*):
- In `products/<slug>/README.md`, *Current Status*: the phase and each in-progress step in a line, the latest handoff, *Next*, the next milestone, last updated. A session's story goes in its handoff, not here.
- In `products/README.md`, the product's row: status, phase in a short phrase, last session date.
- In `BRAIN-INDEX.md`, the product's line: what it is in a sentence, its status and phase.

### New files
Every new file needs a parent line (`> Part of [Parent](path.md)`) and an entry in its folder's `README.md`.

## Step 3: Create the Handoff

If the product README says the repo leads (a section *Where Work Is Tracked*), the repo's own wrap-up writes the session record. Check that it has run, and ask the user to run it first if not. Then write the short handoff that `products/<slug>/handoffs/README.md` describes: it points at the repo's resume point and does not repeat it.

Run `<brain root>/scripts/session-times.sh` for the session's times and copy its `Handoff:` line into **Time:**. Times are measured, never estimated (`CLAUDE.md`, *Organisation-Wide Conventions*). If the script finds no transcript, write `not recorded`. Any other time in the handoff, such as when a task or job started and ended, comes from a `date` stamp or a recorded timestamp.

**A second `/wrap-up` in one session** writes a new handoff, the next number, for the work since the earlier one. The script then counts from the first turn after that `/wrap-up` and says so on its `Since:` line. Leave the earlier handoff as it is: a handoff is a record, and it may be pushed already. Start *What Was Done* with "Follows handoff-NNN, written earlier in this session."

Next number = highest existing `handoff-NNN.md` in `products/<slug>/handoffs/` plus one, zero-padded to three digits. Create `products/<slug>/handoffs/handoff-NNN.md` following `templates/Handoff-Template.md`:

```markdown
> Part of [Handoffs](README.md)

# Session Handoff — NNN

**Date:** YYYY-MM-DD
**Time:** [the `Handoff:` line of `scripts/session-times.sh`]
**Focus:** [one-line summary of what this session was about]

## What Was Done
- [Concrete accomplishment 1]
- [Concrete accomplishment 2]

## Files Changed
| File | Action | Notes |
|------|--------|-------|
| [Architecture](../engineering/Architecture.md) | modified | brief note |
| `src/main.rs` | modified | brief note |

Brain files get a relative link. Code files get backticks, no link.

## Decisions Made
- **[Decision]:** [Rationale]. Alternatives considered: [X, Y].

## Blockers & Issues
- [Description] — **Status:** open/resolved
- [If none: "No blockers identified."]

## Open Questions
- [Anything unresolved that needs future attention]
- [If none: "No open questions."]

## Next Session Recommendations
1. [Most important thing to do next]
2. [Second priority]
3. [Third priority]

**Suggested command:** `/resume <slug>`
```

### The Brain's Handoff

If the session did brain-level work (Step 1), also write `company/handoffs/handoff-NNN.md`, numbered on its own from the highest file there, from the same template and with the same **Time:** line. It holds only the brain-level work: a product's work stays in that product's handoff, so a session that did both writes both. The brain has no execution plan or status lines, so Step 2 doesn't apply to it. Link the brain files outside `products/`, and name a product's files in backticks, so the record still holds after a product moves out of the brain. Its suggested command is `/resume brain`.

The first time, create `company/handoffs/README.md`: the parent line `> Part of [Company](../README.md)`, a line saying it holds the handoffs of sessions that changed the brain itself rather than a product, and an *Index*. Add `- [Handoffs](handoffs/README.md) — sessions that changed the brain itself, not a product` to the *Contents* of `company/README.md`.

## Step 4: Update the Handoffs Index

Add to the *Index* list in `products/<slug>/handoffs/README.md`, and for the brain's handoff in `company/handoffs/README.md`:
```markdown
- [handoff-NNN](handoff-NNN.md) — YYYY-MM-DD — one-line summary
```

## Step 5: Verify

Run the link checker (see *Brain Root*). Fix everything it reports before finishing. New files usually need a parent line and an index entry.

## Step 6: Commit and Push

Running `/wrap-up` is the user's go-ahead to commit and push the brain. Don't stop to ask. It is the only command that pushes: the others commit the files they wrote and leave the push to this step.

- **Stage only this session's files,** by explicit path, never with `git add -A` or `.`. Write each path out in the `git add` command: zsh passes a variable that holds several paths as one, and git refuses it. Commit them with the subject `<slug>: handoff-NNN, <focus>`, or `brain: handoff-NNN, <focus>` when the session changed no product, and a short body if the subject doesn't say enough. A session that wrote both handoffs keeps the product's subject and names the brain's handoff in the body.
- **Earlier commits go out with yours.** Commands run in this session have committed their own files already, and `git log --oneline @{u}..` lists every commit the push will carry. A commit no command of this session made comes from another session on this machine, still open or ended without `/wrap-up`. It is a whole command's work, so it goes out too; name it in the summary.
- **Another session may have the brain open** (its uncommitted files show in `git status`). Leave its files alone and commit only your own paths (`git commit -- <paths>`). Files the user had this session take on at `/resume`, from a session of this product that ended without `/wrap-up`, are this session's: record them in the handoff and commit them. Push without waiting for it: a push carries commits only, so its uncommitted files stay as they are, and its own `/wrap-up` pushes them.
- **If the push is refused** because the remote moved, pull with `--rebase` and push again. If the rebase stops on a conflict, run `git rebase --abort`, stop, and show the user the conflicting files. Never force. Git refuses that pull while another session has uncommitted changes to files git tracks: don't stash or commit them. Leave the push until that session has committed, then pull and push, and say in the summary that the push is waiting, and on what.
- **If the brain isn't a git repository** or has no remote, say so in the summary instead.

**The code.** For each repo in the product's `**Code:**`, run `git -C <repo> status --short --branch`, and `git -C <repo> log --oneline @{u}..` for the commits not pushed. Name its uncommitted changes and unpushed commits in the summary, and ask whether to commit and push them. Do either only on the user's word, and the way the repo's own rules say: a protected branch takes a pull request, and a repo may say when it is pushed. A repo that the README's `**Code pull:**` line marks `skip`, or one with nothing to push, needs no question.

## Step 7: Session Summary

Show the user:
1. Product(s) touched and the number of brain files created/modified
2. Execution plan changes (steps completed, status changes)
3. Handoff file path, and the brain's if Step 3 wrote one
4. The brain commits the push carried, and whether they are pushed
5. Each code repo's uncommitted changes and unpushed commits, and the question whether to commit and push them (Step 6)
6. Top recommendation for next session
7. "Your brain is updated. Run `/resume <slug>` next time to pick up where we left off. If you keep working in this session and change the code or the brain, run `/wrap-up` again before you close it: it writes a new handoff for that work. Questions alone need none." After a session that changed only the brain, the command is `/resume brain`.

## Important Behaviors

- **Thorough but concise:** decisions and rationale, not every keystroke.
- **Never skip the execution plan update.** It is what makes `/resume` work.
- **Write for a reader who has never seen this conversation.**
- **Short or exploratory session?** Still write a handoff. Even a brief one keeps the chain intact.
- **A session that changed only the brain?** Say so, write the brain's handoff (Step 3), skip Step 2, and still run the link checker, then commit and push.
