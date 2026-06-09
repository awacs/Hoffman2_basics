# Check 03 — Scheduler basics

**For lesson:** [03-scheduler-basics.md](../lessons/03-scheduler-basics.md).
**Time:** 15 min (mostly waiting for jobs to start).

## Run

From a login node:

1. Submit `scripts/hello_hostname.sh`:
   ```
   qsub scripts/hello_hostname.sh
   ```
2. Wait for it to finish (`myjobs` shows it as `qw` → `r` → gone).
3. Read the output:
   ```
   cat hello_hostname.o<JOBID>
   ```
4. Open an interactive session:
   ```
   qrsh -l h_data=2G,h_rt=00:30:00
   ```
   Wait for it to land.
5. Inside the qrsh session:
   ```
   hostname
   ```
6. Exit:
   ```
   exit
   ```

## Pass when

- The `.o` file from step 3 contains a hostname starting with `n` (compute node), **not** `login`.
- The `hostname` command inside the qrsh session (step 5) also returns an `n*` hostname.
- After `exit`, your prompt's hostname is back to `login*`.

## Fail modes

- **`.o` file says `login*`** → you ran the script directly (e.g. `bash scripts/hello_hostname.sh`) instead of submitting it. Use `qsub`, not `bash`.
- **qrsh hangs for >10 minutes** → the cluster is busy. Try with smaller resources (`h_data=1G`) or wait.
- **Anything stuck** → `myjobs` to get the ID, `qdel <JOBID>` to cancel.
