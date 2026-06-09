# Check 09 — Array jobs

**For lesson:** [09-array-jobs.md](../lessons/09-array-jobs.md).
**Time:** 10 min.

## Run

```
qsub -t 1-5 scripts/array_template.sh
myjobs
# wait for it to clear
ls -lt array_template.o*
cat array_template.o<JOBID>.1
cat array_template.o<JOBID>.3
cat array_template.o<JOBID>.5
```

## Pass when

- `myjobs` showed **one** job ID with 5 sub-tasks (not 5 separate jobs).
- Five separate output files exist: `array_template.o<JOBID>.1` through `.5`.
- Each output file reports its own `$SGE_TASK_ID` (1, 2, 3, 4, 5 respectively).

## Fail modes

- **Got 5 different job IDs** → you wrote a bash loop (`for i in 1 2 3 4 5; do qsub ...; done`) instead of using `qsub -t 1-5`. Use the array syntax.
- **One `.o` file, no `.<TASK>` suffix** → the `-t` flag was missing from both the script header and the command line. The script already has `#$ -t 1-5`, so `qsub scripts/array_template.sh` (no `-t`) would also work.
- **Some tasks never ran** → check `qacct -j <JOBID>` per task. If sub-task 3 failed, re-run just that one with `qsub -t 3 scripts/array_template.sh`.
