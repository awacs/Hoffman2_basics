# Lesson 00 — Orientation

**Goal:** Have a Hoffman2 account, know what kind of cluster this is, and read the hard rules before touching anything.
**Prereqs:** None.
**Time:** 20 min.

## Why it matters

The hard rules in [CLUSTER_ONBOARDING.md](../CLUSTER_ONBOARDING.md) are the only things that, if violated, cause silent damage you can't undo: compute on a login node gets your account flagged; `$SCRATCH` wipes lose weeks of work; an accidentally-committed VCF clogs your git history forever. Read them before you have any way to break them.

## Background

Hoffman2 is UCLA's shared HPC cluster, run by IDRE. The mechanics that matter for day 1:

- **Scheduler:** Altair Grid Engine (UGE, successor to Sun Grid Engine). Commands: `qsub`, `qrsh`, `qstat`, `myjobs`, `qdel`. Not Slurm — don't follow Slurm tutorials.
- **Node roles:** **Login nodes** (`login*`) are where you SSH in; they're for editing and submitting only. **Compute nodes** (`n*`) are where jobs actually run, allocated to you by the scheduler.
- **Storage tiers:** `$HOME` (small, backed up), `$SCRATCH` (large, wiped on maintenance), project space (large, group-managed). Details in lesson 06.

## Do this

1. Confirm you have a Hoffman2 account. If not, your PI requests one via the IDRE web form — nothing below works without it.
2. Open [CLUSTER_ONBOARDING.md](../CLUSTER_ONBOARDING.md) and read the **Hard rules** section in full. Out loud is not too much.
3. Skim the rest so you know what's there for later.
4. Bookmark the Hoffman2 user guide: https://www.hoffman2.idre.ucla.edu/

## Proficiency check

None — this lesson is read-only. The first observable check is lesson 01's SSH check.

## Go deeper

- Hoffman2 user guide: https://www.hoffman2.idre.ucla.edu/
- The "Working pattern: explore → script → submit" section of [CLUSTER_ONBOARDING.md](../CLUSTER_ONBOARDING.md#working-pattern-explore--script--submit) — the single most important habit for the next 10 weeks.
