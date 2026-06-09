# Lesson 06 — Storage tiers and backup discipline

**Goal:** Know which storage tier is which and why, and have a one-paragraph backup plan you actually execute.
**Prereqs:** Lesson 02.
**Time:** 30 min.

## Why it matters

`$SCRATCH` wipes on maintenance windows. Home has a small quota. Project space is for data, not code. Putting the wrong thing in the wrong place is silent until the wipe — by which time it's too late.

> See [Hard rules 2, 3, 4](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).

## Background

| Tier | Path | Purpose | Retention | Quota |
|------|------|---------|-----------|-------|
| Home | `$HOME` (typically `/u/home/<x>/<user>`) | Code, configs, your git repo | Backed up | Small (~20 GB) |
| Scratch | `$SCRATCH` (typically `/u/scratch/<x>/<user>`) | Job working space, intermediate files | **Wiped on maintenance** | Large |
| Project | `/u/project/<group>` (varies by group) | Shared raw data, large outputs | Group-managed | Large, group quota |

Check your actual quotas:
```
quota -s
myquota                # Hoffman2-specific wrapper if available
```

## Do this

1. Run from a login node:
   ```
   echo "HOME = $HOME"
   echo "SCRATCH = $SCRATCH"
   ls -ld $HOME $SCRATCH
   quota -s 2>/dev/null || myquota
   ```

2. Decide where each of the following lives. Write it down in your decision log (see CLUSTER_ONBOARDING.md's "Required documentation artifacts"):
   - The git repo for your pipeline code.
   - The gnomAD VCFs you're calling against.
   - Per-job intermediate outputs.
   - Final ancestry-call results you want to keep.

3. **Have a backup plan.** Two copies, one off-cluster. For this project:
   - **Code** → private GitHub remote (lesson 07).
   - **Raw data** → either has a documented re-download path (gnomAD is publicly downloadable, so the re-fetch script counts as backup), or is copied to your group's project space.
   - **Final results** → small enough to push to GitHub or a release? Otherwise copy to project space *and* down to your laptop (lesson 11).

4. **Make peace with scratch being temporary.** A useful mental model: scratch is RAM that survives reboots. You can put anything there, but never anything you can't recreate by re-running a script. If recreating costs more than 1 hour of compute, the result also lives elsewhere.

## Proficiency check

[checks/06-storage.md](../checks/06-storage.md).

## Go deeper

- Hoffman2 storage docs: https://www.hoffman2.idre.ucla.edu/Storage/
- `du -sh */` for finding the big directories eating your quota.
- `find $HOME -size +100M` for finding individual fat files that shouldn't be in home.
