# Hoffman2 Tutorial

A short, runnable tutorial for getting productive on the UCLA Hoffman2 cluster for a summer research project (local-ancestry callers on gnomAD data). Designed so:

- **Days 1–2** get you from zero to "I submitted a real batch job, found the output, and have my code in git."
- **Weeks 1–10** the same files work as reference — open a single lesson when you hit a wall.

## Read these first (15 min)

1. [CLUSTER_ONBOARDING.md](CLUSTER_ONBOARDING.md) — the **hard rules**. Read the "Hard rules" and "Working pattern" sections in full before submitting anything. They are the silent-failure mode list.
2. [spec.md](spec.md) — how this tutorial is organized and why. Optional but useful if you want to skim ahead.

## Day-1 path (do in order)

You're in a terminal the whole day. No VS Code yet — that comes day 2, after you can already submit jobs.

| #  | Lesson | Time |
|----|--------|------|
| 00 | [Orientation & account setup](lessons/00-orientation.md) | 20 min |
| 01 | [SSH from a terminal](lessons/01-ssh.md) | 30 min |
| 02 | [Linux essentials refresher](lessons/02-linux-essentials.md) | 45 min |
| 03 | [Scheduler basics — `qsub` and `qrsh`](lessons/03-scheduler-basics.md) | 1 hr |

End-of-day-1 check: `checks/01` through `checks/03` pass. You've run a batch job on a compute node and opened one interactive `qrsh` session.

## Day-2 path (do in order)

| #  | Lesson | Time |
|----|--------|------|
| 04 | [VS Code Remote SSH on a compute node](lessons/04-vscode-compute.md) | 45 min |
| 05 | [Resource flags and debugging failed jobs](lessons/05-resources-and-debugging.md) | 1 hr |
| 06 | [Storage tiers and backup discipline](lessons/06-storage-and-backup.md) | 30 min |
| 07 | [Git on the cluster](lessons/07-git-on-cluster.md) | 45 min |

End-of-day-2 check: `checks/04` through `checks/07` pass. VS Code is open against a compute node (not `login*`); you've intentionally killed a job by exceeding memory and read the exit signal; your repo is on GitHub with data excluded.

**Lesson 04 caveat:** never run VS Code Remote SSH against the login node — its server processes count as compute and violate [Hard rule 1](CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable). Lesson 04 walks through the Hoffman2-specific `run-vscode-compute` workflow that forwards through to a compute node.

## Reference tier (read when you need them)

| #  | Lesson | When you'll need it |
|----|--------|---------------------|
| 08 | [Explore → script → submit](lessons/08-explore-script-submit.md) | First time a one-off command starts repeating itself. |
| 09 | [Array jobs](lessons/09-array-jobs.md) | First time you want to run the same thing per-chromosome or per-sample. |
| 10 | [Environment management (modules & conda)](lessons/10-environments.md) | First dependency that isn't already a `module`. |
| 11 | [File transfer (scp / rsync)](lessons/11-file-transfer.md) | First time you need a result on your laptop, or a file from your laptop onto the cluster. |

## How each lesson is structured

Every lesson has the same headings: **Goal**, **Prereqs**, **Time**, **Why it matters**, **Background**, **Do this**, **Proficiency check**, **Go deeper**. The proficiency check is a self-administered pass/fail in [checks/](checks/) — you run it, you see whether it worked.

## Where things live in this repo

- [lessons/](lessons/) — one file per skill, copy-pasteable.
- [scripts/](scripts/) — runnable templates referenced by the lessons. Use these as starting points; don't retype from memory.
- [checks/](checks/) — proficiency checks, one per lesson.

## Using Claude Code with this tutorial

The onboarding doc's policy applies: AI is a tool you direct and verify. If you ask Claude to draft a submission script, you still must be able to explain every line — including the resource flags and what would happen if they were wrong. The lessons are the ground truth; the AI is a faster way to apply them, not a substitute for understanding them.
