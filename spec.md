# Lesson Plan Spec — Hoffman2 Onboarding

Design document for the tutorial in this directory. Reading order: this file → `CLUSTER_ONBOARDING.md` (already exists, treated as ground truth) → `README.md` (student entry point, to be written) → `lessons/` → `scripts/` → `checks/`.

---

## Audience

One student, ~10 weeks (≈2 months effective), single-author summer research project running local-ancestry callers on gnomAD data on UCLA's Hoffman2 cluster (UGE / Altair Grid Engine). May have written code before but has not used a shared HPC system.

## Goals

The plan must satisfy two distinct uses, in this order of priority:

1. **Bootstrap in 1–2 days.** A student who has never touched the cluster should, by end of day two, be able to: SSH into Hoffman2 from a terminal, navigate the filesystem in bash, request an interactive compute node (`qrsh`), submit a batch job with explicit resource requests, find the output, recover from a failed job, attach VS Code Remote SSH to a compute node (not the login node), and have a git-tracked working directory in `$HOME` with data correctly excluded.
2. **Reference for the next ten weeks.** When she hits a wall later (array jobs, conda envs, rsync, debugging an OOM kill) the relevant lesson is a single file she can re-open, scoped to one skill, with a runnable example and a proficiency check that proves she actually got it.

Both uses share the same files. Day-one lessons are short and linear; later lessons are self-contained reference units that don't assume she just read the previous one.

## Non-goals

- Not a textbook. No history-of-Unix, no UGE internals beyond what the student needs to submit and debug a job.
- Not a substitute for `CLUSTER_ONBOARDING.md`. That doc states the *rules and philosophy*; this plan teaches the *mechanics*. The lessons reference the rules but don't restate them.
- Does not teach the science (ancestry calling, gnomAD schema). That belongs in the research log, not here.
- No ceremony that the onboarding doc explicitly says not to enforce (CI, branching models, coverage targets, etc.).

## Lesson structure

Every lesson file has the same skeleton — predictable so the student can skim:

```
# Lesson NN — <skill>

**Goal:** one sentence.
**Prereqs:** lesson numbers or "none".
**Time:** rough estimate (15 min / 1 hr / etc.).

## Why it matters
2–4 sentences. Concrete failure mode this skill prevents, or capability it unlocks.

## Background
The minimum to do the exercise. Link out for depth.

## Do this
Numbered, copy-pasteable steps. Reference a script in `scripts/` when one exists rather than inlining 30 lines of bash.

## Proficiency check
A self-obvious pass/fail in `checks/NN-*.md`. The student runs it; it either works or it doesn't. No multiple-choice.

## Go deeper
Optional. Pointers to man pages, Hoffman2 docs, or a follow-up lesson.
```

## "Self-obvious check" — what it means

A proficiency check is a concrete, observable, pass/fail task the student performs herself. Pass condition is something she can see in her terminal, not something she has to ask someone about. Examples:

- **Good:** "Submit `scripts/hello_hostname.sh` as a batch job. Pass = the `.o` file contains a hostname starting with `n` (compute node), not `login`."
- **Good:** "Run `git status` in your repo. Pass = no untracked `.vcf` or `.bcf` files appear."
- **Bad:** "Understand how UGE allocates slots." (Not observable.)
- **Bad:** "Discuss array jobs with your advisor." (Not self-administered.)

Each check should take less than 10 minutes, including reading. If a check needs cluster resources, it explicitly says so and uses minimal resources (a 1-min job on 1 core).

## Directory layout

```
Hoffman2_tutorial/
├── CLUSTER_ONBOARDING.md     # ground-truth rules & philosophy (already exists)
├── spec.md                   # this file
├── README.md                 # student entry point: how to use the tutorial
├── lessons/
│   ├── 00-orientation.md
│   ├── 01-ssh.md                       # terminal SSH only; no editor yet
│   ├── 02-linux-essentials.md
│   ├── 03-scheduler-basics.md          # qsub + qrsh; first batch + first interactive
│   ├── 04-vscode-compute.md            # VS Code Remote attached to a compute node
│   ├── 05-resources-and-debugging.md
│   ├── 06-storage-and-backup.md
│   ├── 07-git-on-cluster.md
│   ├── 08-explore-script-submit.md
│   ├── 09-array-jobs.md
│   ├── 10-environments.md
│   └── 11-file-transfer.md
├── scripts/
│   ├── hello_hostname.sh     # minimal qsub: prove you're on a compute node
│   ├── resources_demo.sh     # qsub with explicit -l h_data / h_rt / -pe shared
│   ├── interactive.sh        # qrsh wrapper (small reusable command)
│   ├── array_template.sh     # array job template, parameterized
│   ├── oom_demo.sh           # intentionally exceeds memory, for debugging practice
│   ├── walltime_demo.sh      # intentionally exceeds walltime
│   └── conda_env_template.yml
└── checks/
    ├── 01-ssh.md
    ├── 02-linux.md
    ├── 03-scheduler.md
    ├── 04-vscode-compute.md
    ├── 05-resources-debugging.md
    ├── 06-storage.md
    ├── 07-git.md
    ├── 08-explore-script-submit.md
    ├── 09-array.md
    ├── 10-environments.md
    └── 11-file-transfer.md
```

**Hard rule on lesson 04:** VS Code Remote SSH must connect to a *compute* node, never the login node. Running the Remote-SSH server on the login node violates Hard rule 1 (its file watchers, language servers, and extensions all count as compute on the login node). Lesson 04 teaches the Hoffman2 workflow: from inside a `qrsh` session, run `run-vscode-compute`, set up an `h2compute` SSH host with port-forwarding through the login node, and attach VS Code to that. This is *why* lesson 04 follows lesson 03 (qrsh) and not lesson 01 (SSH) — without a live interactive job, there's no compute node to forward to.

Numbering rationale: lessons 00–07 are the day-one/day-two path (matches the "Day-one blockers" and "Scale & don't-lose-your-work" tiers in `CLUSTER_ONBOARDING.md`). Lessons 08–11 are the reference-when-needed tier; she'll hit each one when the work demands it (first long pipeline → 08; first per-chromosome run → 09; first dependency she can't `module load` → 10; first time she needs results off the cluster → 11).

## Ordering and pacing

**Day 1** (lessons 00 → 03): account, terminal SSH with key auth, basic Linux refresher, first batch job submitted with `qsub` and first interactive session opened with `qrsh`. End-of-day check: hostname batch job ran on a compute node, output located; one successful `qrsh` session opened and exited cleanly.

**Day 2** (lessons 04 → 07): VS Code Remote SSH attached to a compute node via `run-vscode-compute` (only sensible once `qrsh` from lesson 03 is muscle memory), resource flags, reading a killed job's exit signal, scratch vs. home discipline, git repo set up in home with data excluded and pushed to a private remote. End-of-day check: VS Code window open against a compute node hostname (not `login*`); deliberate OOM diagnosed from the `.e` file; repo on GitHub; `.gitignore` blocks data.

**Weeks 1–10 (as needed):** lessons 08 → 11 — pulled in when she first needs them. Each is self-contained.

Why VS Code is day 2, not day 1: jumping straight to a graphical editor lets a student skip past the cluster's actual interface (the shell) and obscures *where* commands are running. If the editor breaks, or she's debugging a stuck job from her phone over SSH, she needs the terminal skills first. And the Hoffman2-specific VS Code workflow *requires* a `qrsh` session as a prerequisite anyway — there is no working VS Code lesson that doesn't presuppose lesson 03.

## Authoring conventions

- Concrete commands over prose. Show, don't explain.
- Every code block is copy-pasteable as-is. Placeholders use `<ALL_CAPS>` and are listed above the block.
- Lessons reference scripts by relative path (`../scripts/hello_hostname.sh`); scripts are runnable on Hoffman2 without edits beyond placeholder substitution.
- Hoffman2-specific details (queues, hostnames, module names) appear only where load-bearing; otherwise prefer UGE-generic syntax that survives a cluster change.
- Hard rules from `CLUSTER_ONBOARDING.md` are linked, not copied. A lesson that touches a hard rule says `> See [Hard rule N](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).`
- No emojis. No filler.

## What this plan deliberately omits

- A scripted "first project" beyond hello-world. The research itself is the first project; manufacturing a fake one wastes a week.
- Performance tuning, profiling, MPI. Not needed for an embarrassingly-parallel per-chromosome workload.
- Singularity/containers. Conda covers the dependency story for this project; add a lesson only if it becomes load-bearing.
- A "cheatsheet" file. Each lesson is already its own cheatsheet for that skill.

## Success criteria for the plan itself

- New student can complete the day-1 and day-2 paths unattended, with the proficiency checks as the only "did I get it?" signal.
- After week 1, the student opens lesson files directly (not via the README index) when she hits a snag — meaning the per-lesson scoping works as reference.
- Zero lessons require editing to run on Hoffman2 today. If a script breaks because the cluster changed, fix the script in place rather than adding a workaround section.
