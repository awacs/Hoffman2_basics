# Lesson 11 — File transfer (`scp` and `rsync`)

**Goal:** Move files between your laptop and Hoffman2 with `scp` for one-offs and `rsync` for anything large or repeated.
**Prereqs:** Lesson 01.
**Time:** 30 min.

## Why it matters

Eventually you'll need a result on your laptop (a plot for a slide), a config from your laptop on the cluster, or to mirror a directory between the two. `scp` is fine for a single file; `rsync` is the right default for everything else — resumable, checksum-verified, only copies what changed.

## Background

Both `scp` and `rsync` run from your **local** machine, not the cluster. Both use SSH under the hood, so the SSH config from lesson 01 (the `hoffman2` alias) works for them automatically.

## Do this

1. **`scp` — single file from cluster to laptop:**
   ```
   scp hoffman2:projects/ancestry-pipeline/results/summary.png ~/Downloads/
   ```

2. **`scp` — single file from laptop to cluster:**
   ```
   scp ~/some_config.yml hoffman2:projects/ancestry-pipeline/configs/
   ```

3. **`rsync` — mirror a directory** (recommended for anything > 1 file):
   ```
   rsync -avh --progress hoffman2:projects/ancestry-pipeline/results/ ~/local-results/
   ```
   Flags:
   - `-a` archive (preserve permissions, timestamps; recursive)
   - `-v` verbose
   - `-h` human-readable sizes
   - `--progress` live progress per file

4. **`rsync` — resume an interrupted transfer.** Just re-run the same command; rsync skips what's already there. This is its superpower over scp.

5. **`rsync` — exclude what you don't want to pull:**
   ```
   rsync -avh --progress \
       --exclude '*.vcf.gz' --exclude '*.bam' \
       hoffman2:projects/ancestry-pipeline/results/ ~/local-results/
   ```

6. **`rsync -n` — dry run before doing anything destructive:**
   ```
   rsync -avhn --delete hoffman2:source/ ~/dest/
   ```
   Shows what would happen without making changes. Run this before any `rsync --delete`.

## Proficiency check

[checks/11-file-transfer.md](../checks/11-file-transfer.md).

## Go deeper

- `man rsync` (long; the `-n` dry-run flag is your safety net).
- For multi-terabyte transfers from project space, ask whether Globus is configured for your group — it's better than rsync at that scale.
- Don't put credentials, keys, or hostnames into rsync commands you share or commit. Use the SSH config alias.
