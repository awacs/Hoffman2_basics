# Lesson 09 — Array jobs

**Goal:** Run the same script across N inputs as one array job instead of N `qsub` calls or a serial loop.
**Prereqs:** Lesson 08.
**Time:** 45 min.

## Why it matters

The ancestry pipeline is embarrassingly parallel — per-chromosome or per-sample. An array job is one `qsub` for all of them; the scheduler handles the fan-out, you can re-run individual sub-tasks if they fail, and `myjobs` shows the whole array as one row. A serial loop turns 22 chromosomes × 30 minutes into 11 hours; an array does it in 30 minutes (modulo queue wait).

## Background

UGE array syntax:

| Syntax | Meaning |
|---|---|
| `#$ -t 1-22` or `qsub -t 1-22 script.sh` | Run 22 tasks, task IDs 1 through 22. |
| `$SGE_TASK_ID` (env var inside script) | The current task's number. |
| Outputs | Each task writes to its own `.o<JOBID>.<TASK>` and `.e<JOBID>.<TASK>` file. |
| `#$ -tc N` | Throttle: run at most N tasks simultaneously (be polite to shared queues). |

## Do this

1. **Look at the template:**
   ```
   cat scripts/array_template.sh
   ```

2. **Run it as a small array:**
   ```
   qsub -t 1-5 scripts/array_template.sh
   myjobs
   ```
   Note: `myjobs` shows the whole array as one job ID; sub-tasks complete independently.

3. **Look at the per-task outputs:**
   ```
   ls -lt array_template.o*
   cat array_template.o<JOBID>.1
   cat array_template.o<JOBID>.3
   ```
   Each task has its own output file. The task ID is in the suffix.

4. **The chromosome pattern.** In a real script, use `$SGE_TASK_ID` to pick a chromosome:
   ```bash
   #!/bin/bash
   #$ -cwd
   #$ -j y
   #$ -l h_data=4G,h_rt=02:00:00
   #$ -t 1-22

   CHR=$SGE_TASK_ID
   my_tool \
       --chr "chr${CHR}" \
       --in path/to/chr${CHR}.vcf.gz \
       --out out/chr${CHR}.out
   ```
   Submit with `qsub script.sh` — the `-t 1-22` is baked into the script.

5. **Re-run a failed sub-task without re-running the whole array:**
   ```
   qsub -t 7 script.sh           # just task 7
   ```

6. **Non-numeric inputs** (e.g. sample IDs). Index into a file:
   ```bash
   SAMPLE=$(sed -n "${SGE_TASK_ID}p" samples.txt)
   my_tool --sample "$SAMPLE" ...
   ```
   Then `qsub -t 1-N script.sh` where `N` is the number of lines in `samples.txt`.

## Proficiency check

[checks/09-array.md](../checks/09-array.md).

## Go deeper

- `qstat -t -j <JOBID>` shows per-task state.
- `-tc 10` is your friend for very large arrays where firing 500 tasks at once would be unfriendly.
- For dependencies between arrays (run array B after array A finishes), use `-hold_jid <JOBID>`.
