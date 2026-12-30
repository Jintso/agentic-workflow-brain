# Changelog

What each release changed, newest first. A release that asks something of you when you upgrade says so under **Upgrade**: which parts of `templates/CLAUDE.md` or the templates changed, or which command to run. Since 2.2.0 the installer merges the templates' changes into your brain itself, and leaves you only a conflict. The installer records the version it installed in your brain's `.claude/brain-version`, so the entries to read are the ones after that version.

Versions are `major.minor.patch`:

- **major:** an existing brain needs more than a merge, or loses a command
- **minor:** a command gains behaviour, or a template or a rule in `templates/CLAUDE.md` changes
- **patch:** a fix that asks nothing of you

## 3.3.0 — 2026-12-30

### Changed

- `/sync` looks for instructions that no longer hold, in the pages of `engineering/` and `operations/` and in each product's `README.md`. It lists what the latest handoffs changed in how things work, and searches the pages for what each change made untrue: a way back that names a script that is gone, a limit that was lifted, a warning about a fault that is fixed. Such a page seldom names the change, so reading it alone doesn't show that it is wrong. It then checks what the pages claim against the code. Before, Step 3 named only the plan, the specs, the scope, the priorities and the stories. It reports first what someone would follow, and names the pages it didn't read. As with all content, it asks before changing anything

### Fixed

- `templates/CLAUDE.md`, the README and `/add-product` give one rule for the *Brain* section of a code repo. It goes in `CLAUDE.md` when the repo is private and every clone of it is used with the brain at the same path, on one machine or on several, and in `CLAUDE.local.md` when a clone lives where the brain isn't. Before, the first two allowed `CLAUDE.md` only for a repo used on one machine, though a brain cloned to the same path everywhere makes the section right on each

### Upgrade

- One sentence under *Code Location* in `templates/CLAUDE.md` changed. The installer merges it into your brain's `CLAUDE.md`. If a repo's *Brain* section went to `CLAUDE.local.md` only because you use two machines, it can stay there

## 3.2.1 — 2026-12-30

### Fixed

- `session-times.sh` takes a shell command for a `/wrap-up`'s commit only when it runs `git commit`. Since 3.2.0, a command that only wrote such a commit's subject down after the word "commit", as a test case or a note does, counted too, and the next handoff started after a `/wrap-up` that never ran. A command that writes down the whole `git commit` line, subject included, still counts

## 3.2.0 — 2026-12-30

### Changed

- `/wrap-up` pushes the brain without waiting for another session's uncommitted files. A push carries commits only, so they were never at risk, and the wait kept a handoff from your other machines until that session ended. It still waits in the one case where git needs it: the push is refused, and those files block the pull that has to come first
- `/resume` reads a session's whole record when the session ran `/wrap-up` more than once. Before, it read only the last handoff, which can hold a few minutes of work, and briefed you on that. It reads three handoffs at most

### Fixed

- `session-times.sh` knows a `/wrap-up` that Claude did by hand, when asked in plain words, by the commit it makes: `<slug>: handoff-NNN, <focus>`. Before, it looked for a handoff made with Claude's Write tool, while sessions write theirs with a shell command, so the next handoff counted the earlier one's time again. In a brain that isn't kept in git, such a `/wrap-up` still leaves no mark
- `/wrap-up` and `/sync` find a phase in a list, such as "Phases 8, 10 and 11 are the current ones". Before, a search for `Phase 10` missed it, and a completed phase went on being called current

## 3.1.3 — 2026-12-30

### Fixed

- `session-times.sh` counts each `/wrap-up` for itself when two turns in a row bring new work and each ends in one. Before, it took the two for one wrap-up run again, and during the second it counted from the work before the first: 36 h 01 min instead of 5 min in the case reported. It happens when Claude starts `/wrap-up` with the Skill tool at the end of a turn, which another session's message can start too, such as the findings `/sync` hands over since 3.1.0. A `/wrap-up` typed again, or one that goes on after waiting on an agent or a run, is still the same wrap-up. Handoffs written before keep the times they have

## 3.1.2 — 2026-12-24

### Fixed

- `/add-product` opens every file of a `.claude/commands` folder that is linked into a vault of the single-product version, before it offers to replace the link. Before, it knew the old brain's commands by their names, and lines a project had added to one of them left the repo without a word. Now it names them and proposes where each goes, such as a rule in the project's `CLAUDE.md`

## 3.1.1 — 2026-12-23

### Fixed

- `/wrap-up` brings an item in `Feature-Priorities.md` level when its first step starts, not only when it is done. Before, the item went on saying `not started` while the plan and the spec said `in_progress`. `/sync` looks for the same mismatch
- `/wrap-up` and `/sync` check `User-Stories.md` as well. Before, neither looked there, and a story could go on saying `planned` long after its step was completed

## 3.1.0 — 2026-12-22

### Changed

- `/sync` offers to send its findings to the product sessions that are open. Each session fixes its own product's files, which it knows best, and `/sync` checks the result. You confirm which session gets what before anything is sent. With no session open, or without Claude Code's tools for messaging sessions, `/sync` asks you about the findings as before

## 3.0.0 — 2026-12-21

### Removed

- `/sprint`, which planned a week of work, and `/migrate`, which imported a vault of the single-product version, 1.0.0. The installer removes both from your brain on an upgrade. A copy you changed stays, and it says so
- With `/migrate` goes the way from 1.0.0: a brain with several products does not work on top of an old vault, and nothing imports one. `/init-brain` stops on an old vault and says so, `/add-product` can read its files as documents about the product, and the README's *Coming From obsidian-brain, 1.0.0* says how to start

### Changed

- `/feature` builds a spec from `templates/Feature-Spec-Template.md` and no longer shows a layout of its own, so your brain's template decides. The template takes over what only the command had: the dependencies, the UI/UX notes, and tasks with their files, what to do and when they are done
- Each task of a spec has a checkbox. `/feature` and `/wrap-up` tick a spec's tasks, and the command's layout gave them nothing to tick
- `/status` reads a product's last five handoffs, the ones its dashboard shows, instead of all of them. The average of steps per session is gone
- `templates/CLAUDE.md`, *The Brain in Git*, names the one exception to stopping when two machines diverge: `/wrap-up` rebases when its push is refused, as it has since 2.0.0, and stops on a conflict. The mentions of `/sprint` and `/migrate` are gone

### Fixed

- `/add-product` looks for a project's memory in the right folder when the path holds a dot, an underscore or another character that isn't a letter or a digit. Claude Code replaces each of them with `-`, not only `/`

### Upgrade

- Nothing to do unless the installer reports a conflict in your `CLAUDE.md` or your feature spec template. The last release with either command is 2.10.0: to import a 1.0.0 vault, `git checkout v2.10.0` and follow its README before you upgrade
- Sprint plans that `/sprint` wrote stay where they are

## 2.10.0 — 2026-12-21

### Changed

- `/wrap-up` brings level what names a finished step outside the plan: the step's spec in `features/`, with its tasks and its status, `MVP-Scope.md` when a milestone is reached or the next one is chosen, and the item in `Feature-Priorities.md`. Most steps don't link their spec, so it looks from both sides, the step's `**Spec:**` line and the spec's tasks. Before, it updated a spec only for a new or rescoped feature, and the next milestone only in the product's README: on a brain of seven products, nine specs of one product still called finished work `planning` or `in_progress`, and four products' `MVP-Scope.md` was a milestone behind
- `/sync` compares the specs, `MVP-Scope.md` and `Feature-Priorities.md` with the plan and its archive, which it didn't before. It lists what it finds with a proposed fix and the step that settles it, and asks, since all of it is content. It reads the archived step before it asks you whether something was done or checked

### Upgrade

- Nothing to merge by hand: this release changes no template. The next `/sync` lists the specs and milestones your brain has left behind

## 2.9.2 — 2026-12-19

### Fixed

- `scripts/session-times.sh` keeps a `/wrap-up` together when it waits on a run or an agent and goes on in the turn the notification starts. Run again in that turn, the script took the first turn for an earlier `/wrap-up` and counted from the second: in one conversation, a handoff's updated **Time:** line measured eight seconds instead of 16 hours. Run in its own session, it now counts a running turn that a task notification or a peer's message started as part of the `/wrap-up` before it. A turn that a prompt started is still new work, even straight after a `/wrap-up`, and in another session's transcript the last turn keeps its own marks
- `scripts/session-times.sh` no longer opens an old turn again after a compaction. The compaction's summary copies an earlier turn's start, so that turn ran on to the end, the time inside turns came out up to an hour too long, and a `/wrap-up` could be taken for the running turn

### Upgrade

- Nothing to do: the installer replaces the script

## 2.9.1 — 2026-12-16

### Fixed

- `scripts/session-times.sh` also knows an earlier `/wrap-up` by the handoff it created, besides the typed command and the Skill tool. A `/wrap-up` asked for in plain words, or run inside another skill's turn, leaves neither of those, so a later `/wrap-up` counted from the one before it and took in the whole session the missed one had recorded: in one conversation, its handoff began 15 hours early. A turn that creates two handoffs in one folder is copying them, as `/migrate` does, and doesn't count as a `/wrap-up`

### Upgrade

- Nothing to do: the installer replaces the script

## 2.9.0 — 2026-12-15

### Changed

- `/sync` says when and where to run it: once, from the brain, after the day's product sessions have ended, since one run checks every product. Started in a product's code repo, it says so in one line and goes on. It leaves alone what other sessions hold. It doesn't edit or stage a file with uncommitted changes it didn't make. It asks before replacing the status lines of a product with commits after its latest handoff, since that product's session may still be at work and its `/wrap-up` replaces them. Before committing, it leaves out a file another session committed or changed meanwhile. Before, four product sessions ran `/sync` within 17 seconds of each other. Three made the same eight fixes, one committed them all under its own subject, and each asked the user different questions about the same brain
- `/resume` offers to bring the product's own plan up to date when it finds drift, instead of offering `/sync` from the product's session
- `scripts/session-times.sh` starts at the session's first turn. Before, it started at the transcript's first timestamp, which can be days older: a transcript often opens with a file-history snapshot whose nested timestamp is a day old, or with a `/clear` that sat idle until the first prompt. A wait of an hour or more between turns is now given as idle time: its total, how many, and the longest, on an `Idle:` line and in the `Handoff:` line. A session that ran `/wrap-up` before counts from the first turn after it, and a `Since:` line says so. A `/wrap-up` counts whether it was typed, or started by Claude with the Skill tool when asked in plain words
- `/wrap-up`, run a second time in one session, writes a new handoff for the work since the first one, and leaves the earlier one as it is. Its summary says to run it again if you keep working and change the code or the brain, and that questions alone need no second run. Before, nothing said, and sessions edited a handoff already written or left their files uncommitted
- `/wrap-up` names each code repo's uncommitted changes and unpushed commits, and asks whether to commit and push them. It does either only on your word, the way the repo's own rules say. Commands still never push code by themselves
- `/resume`, finding the product's files left uncommitted by a session that ended without `/wrap-up`, asks whether that session is still open. If it isn't, it offers to take the files on, and that session's `/wrap-up` records and commits them
- The commands that write the brain say to write each path out in `git add`. zsh passes a variable that holds several paths as one argument, and git refuses it
- `scripts/check-claude-md.sh` checks a code location written `` `path` on `host` `` in the *Code* column only on that machine, by `uname -n`. Before, a repo kept on a build host was reported `NO-REPO` on every other machine, at every `/sync`. `/add-product` writes such a location that way
- `/add-product` says what it costs when a repo keeps leading: two records, and two end steps to keep apart

### Upgrade

- Nothing to merge by hand: this release changes no template
- If a product's code lives on another machine only, write its *Code* cell in `products/README.md` as `` `path` on `host` ``, with the host as `uname -n` gives it there

## 2.8.0 — 2026-11-28

### Changed

- `/sync` fixes by itself only what the brain's own files decide: what the link checker reports where one fix is plainly right, a missing index entry, the status lines copied from the plan and the latest handoff, and a finished phase moved whole to the archive. Everything else is content, and it lists each change with its file, line and proposed fix, and asks first: a count or a fact in prose, a checkbox, a link that isn't broken, a session paragraph to move, a file to create or remove. Records never change: handoffs, ADRs, sprint files and the phases already in the archive. Subagents it starts only read and report. Before, it took "fix everything mechanical" broadly: on a brain of seven products in daily use it made 51 fixes in one commit without asking, among them a count rewritten in an architecture document, and working links repointed inside ADRs
- `/plan` gives a plan the parent line `> Part of [Engineering](README.md)`, as every other file points at its folder's `README.md`. Before, it pointed at `../Execution-Plan.md`, against the brain's rule for parent lines. `/sync` repoints a plan written before this release

### Upgrade

- Nothing to merge by hand: this release changes no template. The next `/sync` repoints the parent lines of your `Plan-*.md` files

## 2.7.0 — 2026-11-06

### Added

- `scripts/user-words.sh` prints what the user said in a session, word for word, from Claude Code's transcript: every message they sent, whether Claude was idle or working, the slash commands they ran, and each answer they gave to Claude's questions with its question and any note. Each comes under its local time. A compaction summary rewords the user, and a handoff quotes them, so `/wrap-up` now quotes the user's decisions from it, and `templates/CLAUDE.md`'s *Compact Instructions* say to read the user's words there after a compaction. It reads the same transcript as `session-times.sh` and needs `jq`
- Checked on two real sessions: every decision a handoff had quoted from the user came out word for word, 23 messages and answers from a 9 MB transcript

### Upgrade

- Merge two lines of `templates/CLAUDE.md` into your brain's `CLAUDE.md`, or let the installer merge them: the paragraph after *Compact Instructions*' list, and `user-words.sh` in *Where Things Are*'s `scripts/` line
- Install `jq` if `jq --version` finds none: your package manager has it (`brew install jq`, `apt install jq`)

## 2.6.0 — 2026-11-06

### Added

- A product's `README.md` can tell `/resume` not to pull a code repo, with a line under `**Code:**`: `**Code pull:** skip — <reason>`. `/resume` then leaves that repo as it is and says in the briefing that it wasn't pulled, and why. Some repos have their own rules for when the checkout is pulled, such as one an editor holds open, where a pull rewrites files under the editor, or one whose agents move it themselves. Before, `/resume` pulled them anyway, or reported the refused pull at every session. `/add-product` writes the line when the repo's rules or the user say so, and leaves it out otherwise: pulling stays the default

### Upgrade

- Nothing to merge by hand: this release changes no template. Add the `**Code pull:**` line to the `README.md` of any product whose code repo `/resume` shouldn't pull

## 2.5.0 — 2026-11-06

### Added

- `check-links.sh` checks each link's `#anchor` against the headings of its target file, as GitHub slugs them, and reports one that matches none as `ANCHOR`. Before, it dropped the anchor and checked only the file, so a link into a heading that was renamed, or moved to `Execution-Plan-Archive.md` with its phase, broke without a word. Its summary line counts the anchors. `/sync` gives the fix: point the link at the heading's current anchor, or ask if none fits
- `templates/CLAUDE.md`, *Links*: a link to a heading uses GitHub's anchor for it

### Upgrade

- Nothing to merge by hand: the installer merges the new *Links* line into your `CLAUDE.md`. Then run `/sync`, which may find anchors that broke before this release

## 2.4.0 — 2026-11-06

### Added

- `/resume` pulls the product's code repo too, with `--ff-only`, and says in the briefing what came in. Before, it pulled only the brain, so a session on a second machine could start from old code. It pulls only that product's repos, and never merges, rebases, stashes or switches branches: if the pull fails, it says why and goes on with the local copy

### Upgrade

- Nothing to merge by hand: this release changes no template

## 2.3.0 — 2026-11-06

### Added

- `check-links.sh` reports a merge the installer left on a conflict, `CLAUDE.md.merge` or `templates/*.merge`, as `MERGE`, with the conflicts still marked in it. `/sync` shows them, proposes a resolution that keeps your text, and writes it over your file once you agree

### Upgrade

- Nothing to merge by hand: this release changes no template

## 2.2.0 — 2026-11-06

The installer merges what the templates changed into your `CLAUDE.md` and templates.

### Added

- On an upgrade, the installer merges what the templates changed since your brain's version into your `CLAUDE.md` and templates: three ways, with `git merge-file`, and the template of your brain's version as the base. It writes a clean merge and shows what it changed. Where you and the template changed the same lines, it leaves your file as it is and writes the merge, with its conflicts marked, to `<file>.merge` beside it. Before, it kept them and printed the `git diff` to merge by hand

### Fixed

- `session-times.sh` wrote "1 turns", and in a session's first turn "0 completed turns and the running one"

### Upgrade

- Nothing to merge by hand: this release changes no template. The installer of this release already merges, so a brain that skipped an earlier entry's merge gets those lines now, unless they conflict with yours. It needs your brain's version as a tag in the clone you install from

## 2.1.1 — 2026-11-06

### Fixed

- `templates/CLAUDE.md` named `company/handoffs/`, which `/wrap-up` creates only at the first session that changes the brain itself. Until then `check-claude-md.sh` reported it as `MISSING`, in every new brain too. The line now points at `company/README.md`, which lists the handoffs once there are any

### Upgrade

- If you merged the `company/README.md` line of *Where Things Are* from 2.1.0, take this wording instead. If you didn't merge it yet, merge this one

## 2.1.0 — 2026-11-06

A record for sessions that change the brain itself, and one rule for when the brain is committed.

### Added

- `/wrap-up` writes a handoff for brain-level work, in `company/handoffs/`: changes to `company/`, the templates, the brain's `CLAUDE.md`, its installed commands, its git setup, or repairs across products. It creates the folder on first use. A session that also worked on a product writes both handoffs
- `/resume brain` briefs from the brain's latest handoff, and the product list shows it
- `/resume` reports commits that a session left unpushed
- `/sync` checks the brain's handoff chain

### Changed

- Every command that writes the brain commits the files it wrote when it finishes, and only `/wrap-up` pushes, once at the end of the session. Before, the rule said only "in the same session", and some commands committed and pushed at once while others waited for `/wrap-up`

### Upgrade

- Merge three lines of `templates/CLAUDE.md` into your brain's `CLAUDE.md`: *Session Protocol*, step 2; *The Brain in Git*, the first bullet; *Where Things Are*, the `company/README.md` line. The installer shows them with `git diff`. The commands follow the new rule without the merge

## 2.0.0 — 2026-11-06

The multi-product brain, rebuilt from 1.0.0 on 2026-09-25 and released for the first time. One brain holds every product of an organisation, each in `products/<slug>/`, and a product session starts in its code repo with the brain attached.

### Added

- Ten commands: `/init-brain`, `/add-product`, `/migrate`, `/resume`, `/wrap-up`, `/plan`, `/feature`, `/sprint`, `/status`, `/sync`
- `/add-product` reads what exists before it asks: the code, the repo's docs and history, and a document kept outside the repo
- `/migrate` imports a 1.0.0 vault into `products/<slug>/`, and leaves the old vault as it was
- Three scripts: `check-links.sh` (the link graph), `check-claude-md.sh` (the paths each `CLAUDE.md` names) and `session-times.sh` (a session's measured times, for the handoff)
- A brain kept in git: `/resume` pulls it, and `/wrap-up` commits and pushes only the session's own files
- `Execution-Plan-Archive.md` in each product, for finished phases
- `tests/run.sh`, regression cases for the scripts and the installer, run by CI on Ubuntu and macOS
- `VERSION`, this changelog, and `.claude/brain-version` in the brain

### Changed

- Standard markdown links instead of wikilinks, and a `README.md` in every folder instead of numbered folders
- `templates/CLAUDE.md` is a map: the rules that hold on every edit, and a pointer for the rest
- The installer asks for a merge only when the templates changed since the version a brain has. Before, it asked whenever a brain's `CLAUDE.md` differed from the template, which after `/init-brain` is always

### Upgrade

- **From 1.0.0:** install into a new directory and run `/migrate /path/to/old-vault`, as this release's README says in *Migrating From obsidian-brain, 1.0.0*. 3.0.0 removed `/migrate`
- **From an install made between 2026-09-25 and this release:** your brain has no `.claude/brain-version`, so the installer can't tell which templates you have. Merge the changes after your install date from *Installed Before 2.0.0?* below

## Installed Before 2.0.0?

Between the rebuild and 2.0.0, `main` was the release, and six commits changed what the installer keeps in your brain instead of replacing. If you installed between two of them, merge what came after. `git -C <this repo> show <commit> -- templates/` shows each one.

| Date | Commit | What changed |
|------|--------|--------------|
| 2026-11-06 | `0d45104` | `CLAUDE.md`: *Session Protocol* pulls the brain at the start and commits and pushes it at the end; a new section, *The Brain in Git* |
| 2026-10-22 | `650e898` | `CLAUDE.md`, *Naming*: the folder example is `addon-manager/`, which `check-claude-md.sh` doesn't read as a path |
| 2026-10-22 | `d196916` | `CLAUDE.md` rewritten as a map: *Where Things Are* replaces *Layout*; new are *Compact Instructions*, *Content* (a summary under each title, templates, status that holds only the present), the archive rule for finished phases, the fork rule, and two standing conventions (times are measured; a `CLAUDE.md` is a map). `Handoff-Template.md`: *Duration* becomes *Time*, from `session-times.sh`. `templates/README.md`: the installer places `CLAUDE.md` |
| 2026-09-29 | `2a4b880` | `CLAUDE.md`, *Code Location*: the *Brain* section goes into `CLAUDE.local.md` whenever a clone of the repo lives where the brain is not |
| 2026-09-28 | `8121d60` | `CLAUDE.md`, *Code Location*: the *Brain* section goes into `CLAUDE.local.md` when the repo is public. Replaced by `2a4b880` |
| 2026-09-28 | `7311f58` | `CLAUDE.md`: a new section, *Brain Root*; a product is also found from the working directory; *Code Location* starts product sessions in the code repo with the brain attached |

## 1.0.0 — 2026-03-25

*obsidian-brain*: one product per vault, eight commands (`/init-brain`, `/resume`, `/wrap-up`, `/plan`, `/feature`, `/sprint`, `/status`, `/sync`), numbered folders such as `00_Company/`, and wikilinks. Tagged afterwards, on 2026-11-06, so that the vaults `/migrate` imports have a version.
