# Lesson 05 — Resource flags and debugging failed jobs

**Goal:** Ask for the right CPU/memory/walltime explicitly, request multi-core jobs correctly, and diagnose why a job was killed.
**Prereqs:** Lesson 03.
**Time:** 1 hr.

## Why it matters

Without explicit resource flags, the scheduler gives you 1 core, 1 GB RAM, and a 2-hour walltime — which silently kills any real job. Knowing what to ask for, and how to read the autopsy when a job dies, is most of what separates a working pipeline from a stuck student. You will hit OOM kills and walltime kills in this project; the only question is whether you've practiced reading them on a fake job first.

> See [Hard rules 5 and 6](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).

## Background

The relevant `qsub` flags (and the `#$ -l` lines you put in scripts):

| Flag | Meaning |
|---|---|
| `-l h_data=<mem>` | Memory **per slot** (per core). Job is killed if it exceeds this. |
| `-l h_rt=HH:MM:SS` | Walltime hard limit. Job is killed when exceeded. |
| `-pe shared N` | Request N cores on **one node** (parallel environment "shared"). Without this, your `-l h_data` only buys you one slot regardless of what your code spawns. |
| `-l highp` | Request the `highp` queue (longer walltimes, may be available to your group). |

The crucial subtlety: `h_data` is **per slot**. `-l h_data=4G -pe shared 4` gives you 4 cores × 4G = **16G total**. Don't double-count.

After a job ends, `qacct -j <JOBID>` shows what actually happened: `maxvmem` (peak memory), `ru_wallclock` (actual runtime), `exit_status`, and `failed` (scheduler-level reason if any).

## Do this

1. **Look at the resources demo:**
   ```
   cat scripts/resources_demo.sh
   ```
   Note `#$ -l h_data=2G,h_rt=00:10:00` and `#$ -pe shared 2`.

2. **Submit and inspect:**
   ```
   qsub scripts/resources_demo.sh
   myjobs
   qstat -j <JOBID>        # shows the resources actually granted
   ```

3. **Force an OOM kill** — critical practice; you need to know what a memory kill looks like *before* it happens to a job you care about:
   ```
   qsub scripts/oom_demo.sh
   ```
   Wait for it to finish. Look at the `.e` file:
   ```
   cat oom_demo.e<JOBID>
   ```
   You should see `MemoryError`, `Killed`, or scheduler-level messages about exceeding `h_data`.

4. **Force a walltime kill:**
   ```
   qsub scripts/walltime_demo.sh
   ```
   Wait ~2 minutes. Look at the `.e` file and `qacct`:
   ```
   cat walltime_demo.e<JOBID>
   qacct -j <JOBID>
   ```
   You'll see UGE killing the job once `h_rt` is exceeded; `qacct` shows `failed 100` or an exit status reflecting SIGKILL.

5. **Right-size for real work.** When you write your first real job script:
   - Estimate memory from a small interactive run (`qrsh` + watch with `top`).
   - Estimate walltime with a 2–3× safety factor.
   - Use `-pe shared N` only if your code actually parallelizes; don't ask for cores you won't use.
   - When in doubt, ask for a little more; the cost is a slightly longer queue wait, not a kill.

## Proficiency check

[checks/05-resources-debugging.md](../checks/05-resources-debugging.md).

## Go deeper

- `qacct -j <JOBID>` post-mortem: read `maxvmem` to right-size `h_data` for next time.
- Hoffman2 scheduler/queue docs: https://www.hoffman2.idre.ucla.edu/scheduler/
- Multi-node MPI jobs use a different `-pe` (not `shared`). Not relevant for this project's embarrassingly-parallel workload.
