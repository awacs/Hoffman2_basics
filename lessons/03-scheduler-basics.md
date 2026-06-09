# Lesson 03 — Scheduler basics (`qsub` and `qrsh`)

**Goal:** Submit a batch job, open an interactive compute-node session, and check job status.
**Prereqs:** Lesson 02.
**Time:** 1 hr (mostly waiting for jobs to start).

## Why it matters

This is the core of the cluster: you don't run things directly, you ask the scheduler to run them on a compute node. Every minute of real work for the next 10 weeks goes through these three commands. Day-1 students often try to "just run it on the login node to test" — don't. That habit is exactly what Hard rule 1 forbids.

> See [Hard rule 1](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).

## Background

The scheduler is UGE (Altair Grid Engine).

| Command | Purpose |
|---|---|
| `qsub <script.sh>` | Submit a batch job. Returns a job ID. |
| `qrsh ...` | Open an interactive session on a compute node. Your terminal connects there until you `exit`. |
| `myjobs` | List your queued/running jobs. |
| `qstat -j <jobid>` | Detailed info on a job. |
| `qdel <jobid>` | Cancel a job. |

Inside a job script, lines starting with `#$` are scheduler directives:
- `#$ -cwd` — run the job from the current working directory.
- `#$ -j y` — merge stderr into stdout.
- `#$ -o <path>` — where stdout goes (default: `<script>.o<JOBID>` in cwd).
- `#$ -N <name>` — job name.

## Do this

1. **Look at the demo script:**
   ```
   cat scripts/hello_hostname.sh
   ```

2. **Submit it:**
   ```
   qsub scripts/hello_hostname.sh
   ```
   Output: `Your job <JOBID> ("hello_hostname") has been submitted`.

3. **Watch it:**
   ```
   myjobs
   ```
   It will show as `qw` (queued, waiting) → `r` (running) → disappear (done). For a 1-minute job, this happens quickly.

4. **Find the output:**
   ```
   ls -lt hello_hostname.o*
   cat hello_hostname.o<JOBID>
   ```
   The `.o` file is stdout, `.e` is stderr (separate unless `-j y`).

5. **Open an interactive session:**
   ```
   qrsh -l h_data=2G,h_rt=00:30:00
   ```
   Wait for it to land (seconds to minutes depending on load). When it does, your prompt's hostname changes from `login*` to something like `n1234`. You're on a compute node.

6. **Verify where you are:**
   ```
   hostname
   ```
   It should NOT start with `login`. If it does, something went wrong — exit and ask for help.

7. **Exit cleanly:**
   ```
   exit
   ```
   You're back on the login node.

## Proficiency check

[checks/03-scheduler.md](../checks/03-scheduler.md).

## Go deeper

- Resource flags (`-l h_data`, `-l h_rt`, `-pe shared N`) are lesson 05. The defaults are minimal — for any real job you'll override them.
- VS Code on a compute node (lesson 04) is built directly on `qrsh` — you'll start a `qrsh` session and attach VS Code to it.
- `man qsub`, `man qrsh`.
- `qhold <jobid>` / `qrls <jobid>` for pausing and resuming queued jobs.
