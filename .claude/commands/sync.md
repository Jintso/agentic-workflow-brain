# /sync — Brain Health Check and Auto-Repair

You are auditing the whole brain for structural and content issues and fixing them. This keeps the link graph clean so every file is reachable from `BRAIN-INDEX.md`.

## Brain Root

Every brain path in this command (`BRAIN-INDEX.md`, `products/...`, `templates/...`, `scripts/...`) is relative to the **brain root**, not to the working directory. The brain root is the directory that holds both `BRAIN-INDEX.md` and `products/`: either the working directory or one attached with `--add-dir`. Find it first. If no such directory is available, stop and tell the user to attach the brain with `claude --add-dir /path/to/brain`. If the brain's `CLAUDE.md` is not in context, read it from the brain root. Run the link checker as `<brain root>/scripts/check-links.sh <brain root>`.

In a brain kept in git, commit the brain files this command wrote when it finishes, and only those: stage them by explicit path, never with `git add -A` or `.`. Write each path out in the `git add` command: zsh passes a variable that holds several paths as one, and git refuses it. The subject is `<slug>: /<command>, <what changed>`, or `brain: /<command>, <what changed>` when the change isn't one product's. Don't push: the session's `/wrap-up` pushes once, at its end. A code repository follows its own rules.

## When and Where to Run It

One run covers the whole brain: every product folder, and each product's code repo through the *Code* column of `products/README.md`. Run it once, from the brain, rather than in each product's session, and best after the day's product sessions have ended with `/wrap-up`. A session still at work has files it hasn't committed and status lines its own `/wrap-up` will replace, and a second `/sync` running beside this one edits the same files.

- **Started in a product's code repo?** Say in one line that `/sync` checks every product, not only this one, and that it is best run from the brain once the other sessions have ended. Then go on.
- **Another session's files.** Before the first fix, run `git -C <brain root> status --short`. A file with uncommitted changes this session didn't make belongs to another session, still open or ended without `/wrap-up`: don't edit it and don't stage it. Report what it would have fixed there; Step 4 can hand it to that session.
- **A product still at work.** A commit to a product's folder after the commit of its latest handoff, and not this session's, comes from a command of a session that hasn't wrapped up yet, or never did. Its status lines aren't mechanical then: list them with the proposed fix and ask, rather than replacing them.
- **Before committing,** run `git -C <brain root> status --short` again. If another session committed one of this run's files meanwhile, or a file now holds changes this run didn't make, leave it out of the commit and say so.

## What It Changes Without Asking

A fix is mechanical when the brain's own files decide it, with no judgement about what a text means. Make those without asking:

- What the link checker reports, where one fix is plainly right: a broken path or a stale anchor with one clear match, a missing parent line, an orphan's entry in its folder's `README.md`, a wikilink whose file exists.
- An entry missing from a folder's `README.md`, and a row of `products/README.md` or a line of `BRAIN-INDEX.md` for a product folder that exists or no longer does.
- The status lines, copied from the plan and the latest handoff: a product's row in `products/README.md`, its line in `BRAIN-INDEX.md`, the phase and date in its *Current Status*, and a step's `**Status:**` when its tasks and the handoffs agree. Not for a product still at work (*When and Where to Run It*).
- A phase whose steps are all `completed`, moved whole to `Execution-Plan-Archive.md` and left as its one-line entry.

Everything else is content, and changes only after the user agrees: list each with its file and line and a proposed fix, and ask. That covers any other wording (a count, a fact, a tense, a description), a checkbox, a feature spec's status, a link that isn't broken, a session paragraph to move to the archive, and a file to create or remove.

Records never change: handoffs, ADRs, and the phases already in `Execution-Plan-Archive.md`. A record that is wrong is reported, and the user decides, for example with a new ADR that supersedes the old one.

## Step 1: Run the Link Checker

Run the link checker (see *Brain Root*). It is deterministic and reports seven kinds of issue:

| Code | Meaning | Fix |
|------|---------|-----|
| `BROKEN` | A relative link points at a file that doesn't exist | Correct the path when one file plainly matches, such as a typo or a file that moved. Otherwise propose the closest match, a stub or the link's removal, and ask. |
| `ANCHOR` | A link's `#anchor` matches no heading in its target file | Point it at the heading's current anchor when one heading plainly matches, which may have moved to another file such as the archive. Otherwise ask. |
| `WIKILINK` | A leftover `[[wikilink]]` | Convert to a relative markdown link to the matching file. If no file matches, ask. |
| `NO-PARENT` | File lacks a `> Part of [...](...)` first line | Add it, pointing at the folder's `README.md` (or the product README for `Execution-Plan.md`). |
| `ORPHAN` | No other file links to this one | Add it to its folder's `README.md`. |
| `CROSS-PRODUCT` | A file in one product links into another product | Propose moving the shared material to `company/` and linking there from both, or dropping the link, and ask. |
| `MERGE` | The installer's merge of `CLAUDE.md` or a template is left beside it as `<file>.merge`, with conflicts marked | Show each conflict and propose a resolution that keeps the brain's own text and takes the template's new rule. Once the user agrees, write the result over the file and delete the `.merge`. A `.merge` with no conflicts left only needs that last step: ask before it. |

Fix what is mechanical without asking (*What It Changes Without Asking*), then re-run until only what waits on the user is left.

Then run `<brain root>/scripts/check-claude-md.sh <brain root>`. It reads the files Claude Code loads as project memory, `CLAUDE.md`, `CLAUDE.local.md` and `.claude/CLAUDE.md`, in the brain and at each product's code location, and reports four kinds of issue:

| Code | Meaning | Fix |
|------|---------|-----|
| `MISSING` | A path one of the files names no longer exists | Find where the file went and propose the corrected pointer, or the pointer's removal. If the path is an example, not a pointer, put "for example" before it on its line: the checker skips what follows. |
| `DANGLING` | One of the files is a symlink whose target is gone | Say where it pointed. Propose a real file in its place, or the symlink's removal. |
| `NO-FILE` | A code location has none of the files | Offer the repo the *Brain* section from `/add-product` Phase 3, step 4. |
| `NO-REPO` | A code location in `products/README.md` is not a folder on this machine | Find where the repo went and correct the *Code* column and the product's `README.md`. If it isn't on this machine, ask. A repo kept on one other machine is written `` `path` on `host` `` in the *Code* column, and the checker skips it elsewhere: propose that when the user says so. |

A file in a code repo changes only after the user agrees, so list those fixes and ask; fix the brain's own without asking.

## Step 2: Structural Checks

### Root
- `BRAIN-INDEX.md` links to `company/README.md`, `products/README.md`, `templates/README.md`, and every product README.
- `products/README.md` has exactly one row per folder in `products/`; no rows for folders that don't exist.
- Each product's row (status, phase, last session) matches its `README.md` and its latest handoff.

### Per product
- Each folder `README.md` links every file in its folder.
- *Current Status* in the product README matches the execution plan (phase) and the latest handoff (last updated).
- No links from this product's folder into another product's folder. Propose moving shared material to `company/`.
- A `Plan-*.md` in `engineering/` whose parent line points at `../Execution-Plan.md`: point it at `README.md`, the folder's index that lists it.

**Fix:** update indexes, parent lines and status lines directly.

## Step 3: Content Checks (per product)

### Execution plan drift
Compare `Execution-Plan.md` against the last three handoffs:
- A phase with every step `completed` still in the live plan? Move it whole to `Execution-Plan-Archive.md` and leave its one-line entry (`CLAUDE.md`, *Execution Plan Format*). A product without the archive gets one as `/add-product` Phase 2 creates it, listed under *Quick Links*.
- Session paragraphs in the plan, or a *Current Status* that retells sessions? Propose moving them to the archive's *Session log* or *Status history*, and move them once the user agrees; the handoffs are the record.
- Completed steps still marked `not_started` or `in_progress`?
- Steps marked `in_progress` with no recent handoff mentioning them?
- Task checkboxes inconsistent with step statuses?
**Fix:** set a step's status when its tasks and the handoffs agree. List every other discrepancy with a proposed fix, and ask.

### Specs and scope behind the plan
Compare each spec in `features/`, `MVP-Scope.md`, `Feature-Priorities.md` and `User-Stories.md` with the plan, its archive and *Current Status*. A step belongs to a spec when its `**Spec:**` line links it, or when a task in the spec names the step.
- A spec's **Status:** that disagrees with its steps: `planning` though one has started, `in_progress` though all are `completed` and no task is open, `completed` though one is open?
- A spec's task still open though its step is `completed`?
- A milestone `MVP-Scope.md` calls the next one though it was reached, or a next one it doesn't name?
- A line that lists phases, such as "Phases 8, 10 and 11 are the current ones", with one that is `completed`? A search for `Phase 10` misses it: search for `Phases` too.
- A priority, a backlog item or a line under the plan's *Not Scheduled* that calls finished work left, or work that has started not started?
- A user story called planned though its step is `completed`, or called current though what it describes was dropped?
**Fix:** list each with its file, line and proposed fix, and the step that settles it, and ask. Before asking whether something was done or checked, read the step in the plan or its archive: the answer is often written there.

### Instructions that no longer hold
The pages of `engineering/` and `operations/`, and the product's `README.md`, say how things work and what to do when they break. A session that changes how something works often corrects one page and leaves another. Check them from both sides:
1. **From each change to the pages.** List what the handoffs since the last `/sync` (`git log --grep='/sync'` in the brain; at least the last five) changed in how something works: a thing added, moved, removed or switched off, a fault fixed, a rule or a permission changed. For each change, ask what it makes untrue, and search every page for that, in plain words as well as by name. An installer that now carries the settings over makes "copy your settings aside first" wrong, and that line never names the installer.
2. **From each page to its source.** Read the pages, and check what they claim against the plan and against the code, where its repo is on this machine.

Report first what someone would follow, and last a count, a version or a list that fell behind:
- A command, a route or a recovery step that goes through something that is gone, that would undo a later change, or that leaves out a better way there is now?
- A warning, a limit or a workaround that no longer holds?
- A claim about what the code or a service does, such as where an alert goes, that the code doesn't bear out?
- Something called open or planned that is done?
**Fix:** list each with its file, line and proposed fix, and what settles it, and ask. Check the facts in the proposed wording against their source too. Where the code does something else than the page says, the code may be what is wrong: ask which of the two to change. An ADR is a record, and so is a `Plan-*.md` whose step is `completed`: report a line in that plan only when a current page sends the reader there for instructions. Name in the report the pages that weren't read.

### Stale content markers
Search for `TODO`, `FIXME`, `HACK`, `XXX`, `[placeholder]`, `[TBD]`, `[fill in]`, and headers with nothing beneath them.
**Fix:** list each with file and line. Offer to resolve.

### Stub files
Files with fewer than three lines of real content, excluding the parent line and headings.
**Fix:** flag them and ask whether to fill in or remove.

### Handoff chain integrity
Handoffs are numbered sequentially per product with no gaps, and the latest one reflects the actual state. The same holds for the brain's own handoffs in `company/handoffs/`, each listed in `company/handoffs/README.md`, which `company/README.md` links.
**Fix:** flag gaps. Never generate missing handoffs.

## Step 4: Offer the Findings to the Open Sessions

A product's own session knows its history, and can often settle a finding from it instead of asking the user. So when findings wait on the user and that product's session is open, the user can have the session fix them.

Offer this only when the session has a tool that lists the other Claude sessions and one that messages them (`ListAgents` and `SendMessage`), and at least one listed session may belong to a product with findings. Otherwise skip this step without mentioning it: the user answers the findings here.

1. **Commit first.** Commit this run's own fixes, so no session meets them half done.
2. **Propose who gets what.** After the report, show one line per product with findings: the session you think is its own, and how many findings it would get. A session's name is a label and may not match the product's folder, so mark a guess as one.
   - Only sessions on this machine: another machine works on its own clone of the brain.
   - Only sessions that work on this brain. The list also shows those of another brain or of none, and doesn't say which: leave out one you know works elsewhere, and say where you can't tell.
   - Leave out a session the user's instructions keep out of messaging.
   - What stays here: a product with no open session, and the files outside the product folders, such as `BRAIN-INDEX.md`, `products/README.md` and `company/`.
3. **Ask,** and send nothing before the answer: fix the findings here, or send them to the sessions as listed. The user can correct a pair or keep a product here.
4. **Send one message per session,** and ask for a notice when it goes idle (`notify_when_idle`). The first line says what it is about. The message holds:
   - the brain root as a full path, so a session of another brain notices the mistake
   - each finding of that product, with its file, line and proposed fix, and none of another product's
   - that the user chose to hand them over, and that the session checks each against its own history before changing it, and asks the user what it can't settle
   - that it edits only its product's files, never a record, commits them by explicit path and doesn't push. A change in the code repo follows that repo's rules
5. **Leave those products alone.** From then on this run edits no file of a product it handed over. Go on with the findings that stayed here.
6. **Check the result.** Don't poll: the notices arrive by themselves. A notice says that the session is idle, not that it is done, so read its commits and the files, then re-run both checkers. Report each finding as fixed with its commit, declined with the session's reason, or still open. A message that was refused, or a session that ended or never answered, leaves its findings open: say so, and offer to fix them here.

## Output Format

```
🔍 Brain Sync Report
═══════════════════════════

Link checker:      [files] files, [links] links, [issues] issues
✅ Passed checks:  [count]
⚠️ Issues found:   [count]
🔧 Auto-fixed:     [count]
❓ Needs input:    [count]

──────────────────────────

[For each category with findings:]

### [Category]
[Issue]
→ **Fixed:** [what was done]
  or
→ **Needs input:** [question for the user]

──────────────────────────

Brain health: [Healthy / Needs Attention / Needs Repair]
```

## Behavior

- **One run for the whole brain,** from the brain, after the product sessions have ended (*When and Where to Run It*). Leave another session's uncommitted files alone.
- **Auto-fix mechanical issues** without asking, as *What It Changes Without Asking* lists them, and nothing more.
- **Ask before changing content**: every other edit, a file created or removed, a link that isn't broken. Group the questions by product, each with its file, line and proposed fix.
- **Send nothing to another session** before the user has agreed who gets what (Step 4).
- **Never change a record:** handoffs, ADRs, the archive's finished phases.
- **Subagents read and report.** If the audit is split among subagents, this session makes every edit, by the same rules.
- **Never delete files** without explicit confirmation.
- **Report only issues**, not every file that is fine.
- If everything is clean: "Brain is healthy. No issues found."
