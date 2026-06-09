# Check 06 — Storage tiers

**For lesson:** [06-storage-and-backup.md](../lessons/06-storage-and-backup.md).
**Time:** 5 min.

## Run

From a login node:

```
df -h $HOME
df -h $SCRATCH
quota -s 2>/dev/null || myquota
```

Then answer these three questions out loud (or in your decision log):

1. Which path will my git repo live in?
2. Which path will gnomAD VCFs live in (whose space)?
3. Which path will per-job intermediate outputs live in, and what happens to them at the next maintenance window?

## Pass when

- All three answers are specific paths (not "home" — "$HOME" or `/u/home/<x>/<user>`).
- The answer to (3) explicitly contains the words "wiped", "deleted", or "ephemeral".
- The answer to (1) is NOT `$SCRATCH`.

## Fail modes

- **Wrote `$SCRATCH` for question 1** → re-read [Hard rule 3](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable). Your code does not live on scratch.
- **Don't know what space the lab's gnomAD data lives in** → ask your PI/labmate which `/u/project/<group>` or `/u/scratch/<group>` path is yours. This is a normal question for day 1.
