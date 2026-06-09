# Check 05 — Resources and debugging

**For lesson:** [05-resources-and-debugging.md](../lessons/05-resources-and-debugging.md).
**Time:** 15 min.

## Run

1. Submit `scripts/oom_demo.sh`. Wait. Read the `.e`:
   ```
   qsub scripts/oom_demo.sh
   # wait for myjobs to clear it
   cat oom_demo.e<JOBID>
   ```
2. Submit `scripts/walltime_demo.sh`. Wait ~2 minutes. Read the `.e`:
   ```
   qsub scripts/walltime_demo.sh
   cat walltime_demo.e<JOBID>
   ```
3. After both finish, run:
   ```
   qacct -j <OOM_JOBID>
   qacct -j <WALLTIME_JOBID>
   ```

## Pass when

- The OOM job's `.e` shows a memory-related kill: `MemoryError`, `Killed`, or a scheduler message about exceeding `h_data`.
- The walltime job's `.e` or `qacct` shows it was killed for exceeding `h_rt`: look for `failed 100`, an exit status reflecting SIGKILL, or `ru_wallclock` near 60s.
- You can articulate the difference in one sentence: OOM kills when a process tries to allocate past its memory budget; walltime kills the whole job at the time limit regardless of what it's doing.

## Fail modes

- **OOM didn't fire (Python errored cleanly with `MemoryError`)** → that's a pass too. The lesson is "the allocation failed, you can see why in `.e`," not "the kernel signalled exactly SIGKILL."
- **Both jobs ran fine to completion** → `h_data` or `h_rt` got overridden somewhere. Verify the `#$` directives in the scripts weren't edited away.
- **`qacct -j <ID>` says "job-array task does not exist"** → wait a minute and retry; qacct is sometimes a few seconds behind.
