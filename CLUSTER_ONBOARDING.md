# Hoffman2 Cluster Onboarding & Skills Checklist

Working environment for a summer research project running ancestry callers (local-ancestry / CRF-style tools) on gnomAD data on the UCLA Hoffman2 cluster.

This document is both an onboarding checklist for the student and a context file for Claude Code. When using Claude Code, prefer solutions that respect the constraints in the **Hard rules** section below — several of them are silent, irreversible failure modes if violated.

---

## Hard rules (Hoffman2-specific, non-negotiable)

These are the constraints where a wrong default is silent and the damage is irreversible. State them on day one.

1. **Never run compute on the login node.** All jobs — batch or interactive — must go through the scheduler (UGE/Altair Grid Engine). Any process on a compute node not started by Grid Engine is killed without warning, and heavy work on the login node will get the account flagged. Login node is for editing, submitting, and light monitoring only.
2. **$SCRATCH is wiped on maintenance windows. It is not storage.** Anything to keep — code, repo, results — lives in home or project space. Large data lives on project storage.
3. **The git repo lives in home (or project space), never on $SCRATCH.** Committing diligently to a repo that then gets wiped defeats the purpose.
4. **Data and large files never go in the repo.** gnomAD VCFs, reference panels, and large outputs are `.gitignore`d. Version code and small configs only; the README documents where the data lives.
5. **Explicitly request resources.** With no flags, the scheduler defaults to 1 core, 1 GB memory, 2-hour runtime — which silently kills any real job.
6. **Multi-core needs a parallel environment.** Requesting `-l h_data=...` does not get you multiple cores. Use `#$ -pe shared N` for an N-core job on one node; otherwise you tacitly get 1 slot even if your code spawns N threads.

---

## Skills checklist

### Day-one blockers (cannot do anything without these)

- [ ] **SSH / remote access** — key-based auth; tmux or screen so a dropped connection doesn't lose a session. (On Windows: PuTTY/WinSCP or, preferred, VS Code Remote SSH.)
- [ ] **Linux command line** — filesystem navigation, file operations, permissions, pipes, redirection. Comfortable living in a terminal without a GUI.
- [ ] **The scheduler (UGE)** — submission scripts, `qsub` / `myjobs` / `qdel`, `qhold` / `qrls`. Internalize: login node submits, compute nodes compute.

### Scale & don't-lose-your-work tier

- [ ] **Resource specification** — `#$ -l h_data=<mem>,h_rt=HH:MM:SS`; the `-pe shared N` request for multi-core jobs; reading why a job was killed (out-of-memory vs. walltime).
- [ ] **Array jobs** — one script across many inputs (per-chromosome, per-sample) instead of a serial loop. The pipeline is embarrassingly parallel; treat it that way.
- [ ] **File transfer** — `scp` / `rsync` between local and cluster; knowing which storage tier is which (home vs. scratch vs. project) and their quotas.
- [ ] **Environment management** — `module load` for cluster software; conda/mamba for the project's own dependencies; pin versions for reproducibility.
- [ ] **Storage-tier discipline** — see Hard rules 2–4. Know what scratch is and isn't.
- [ ] **Backup** — work exists in at least two places, one off-cluster. The git remote covers code; raw data and large outputs need a separate deliberate copy or a documented path to regenerate them.
- [ ] **Git, set up for the cluster** — repo in home (not scratch), pushed to a private GitHub remote via SSH key or token; data `.gitignore`d. Commit working states before changing them. Floor only — no branching/PR ceremony.

### Picked up by necessity (slow without, but learnable on the job)

- [ ] **Editor over SSH** — vim/nano, or VS Code Remote SSH.
- [ ] **Basic shell scripting** — variables, loops, exit codes, stringing commands into a runnable script.
- [ ] **Reading logs / non-interactive debugging** — stdout/stderr files, exit status, diagnosing a job you weren't watching. The core skill of batch computing: you don't see it fail in real time.

---

## Working pattern: explore → script → submit

The single most important habit, and the one that doubles as the reproducibility deliverable:

1. **Explore interactively** for the part you don't yet understand — debugging, checking output shapes, figuring out why a tool errors. Use an interactive session on a *compute node* (`qrsh`), wrapped in tmux so a disconnect doesn't lose your place.
2. **Crystallize into a script** the moment you know what the commands should be. The script becomes the artifact and the documentation.
3. **Submit as a batch job** (`qsub`) for anything run to completion. A batch job runs on a compute node independent of your connection, tmux, and login node, and emails you when done.

**Rule of thumb:** if you've run it more than twice, or it takes more than a few minutes, it should be a script you submit — not commands you type.

### tmux quick reference

- `tmux new -s work` — start a named persistent session
- `Ctrl-b` then `d` — detach (session keeps running on the server)
- `tmux attach -t work` — reattach
- `tmux ls` — list sessions
- Note: Hoffman2 has multiple login nodes. An empty `tmux ls` after reconnecting usually means you landed on a different login node, not that work was lost — reconnect to the same node (shown in the prompt).

---

## Discipline expectations (what to enforce, what not to)

**Enforce from day one (catastrophic if absent):**
- Git committing with real messages, pushed to a remote. Frame it as insurance: set it up before you need it, because the moment you need it is too late.
- The storage/backup hard rules above.

**Defer until the wall is hit (recoverable, and the lesson lands harder through experience):**
- Code organization / modularity — let tangled code cause real pain, then teach into it.
- Documentation depth beyond the two required artifacts below.

**Do NOT enforce (ceremony that wastes a 10-week single-author project):**
- Test coverage targets, branching models, CI, linting, type hints. A few sanity-check tests on load-bearing correctness logic (e.g. polarization, coordinate handling) is the right amount — driven by correctness risk, not coverage ideology.

**Two required documentation artifacts:**
1. **Decision log** — a running markdown doc of decisions and sanity checks ("used reference panel X because Y; here's a plot showing ancestry proportions match expectation for known-admixed samples"). Doubles as comprehension forcing-function and final-talk skeleton.
2. **README** — enough to re-run the pipeline from scratch: environment, commands, where the data lives.

---

## Using Claude Code with this project

- AI coding is allowed as a tool the student **directs and verifies**, not an oracle she trusts.
- Standing requirement: she must be able to explain any submitted code line by line, including code the AI wrote. "I don't know why this works" is a failing answer.
- Lean on it freely for boilerplate and glue (argument parsing, plotting, submission scripts, file wrangling) where errors are cheap and verification is easy.
- Be warier on load-bearing correctness logic (caller invocations, reference panel handling, coordinate/polarization steps) — understand those deeply even if the AI drafts them, because wrong-but-plausible output is the main failure mode for a project graded on correctness.
- The decision log should note where AI was leaned on and how the output was verified.
