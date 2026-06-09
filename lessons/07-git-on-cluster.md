# Lesson 07 — Git on the cluster

**Goal:** A git repo in `$HOME`, pushed to a private GitHub remote via SSH, with data correctly excluded.
**Prereqs:** Lessons 02 and 06.
**Time:** 45 min.

## Why it matters

Without a git remote, every change is one accidental `rm -rf` away from gone. Without a `.gitignore` that excludes data, you'll eventually try to commit a 10GB VCF, get the push rejected (or worse, succeed and bloat the repo permanently). Set this up before you need it — the moment you need it is too late.

> See [Hard rules 3 and 4](../CLUSTER_ONBOARDING.md#hard-rules-hoffman2-specific-non-negotiable).

## Background

The cluster has `git` installed — `git --version` to confirm. Hoffman2 talks to GitHub via SSH (key auth) or HTTPS+PAT. SSH is less fiddly long-term and is what this lesson uses.

The key from lesson 01 (`~/.ssh/id_ed25519`) authenticates *your laptop* to Hoffman2. You need a separate key on Hoffman2 itself for Hoffman2 → GitHub. Don't reuse keys across machines.

## Do this

1. **Create the repo locally on the cluster, IN HOME (not scratch):**
   ```
   mkdir -p $HOME/projects/ancestry-pipeline
   cd $HOME/projects/ancestry-pipeline
   git init
   ```

2. **Set your identity (per-repo, not global — this is a shared cluster):**
   ```
   git config user.name "Your Name"
   git config user.email "you@example.com"
   ```

3. **Make a Hoffman2-side SSH key for GitHub:**
   ```
   ssh-keygen -t ed25519 -f $HOME/.ssh/id_ed25519_github -C "hoffman2-to-github"
   cat $HOME/.ssh/id_ed25519_github.pub
   ```
   Copy the printed public key to GitHub: Settings → SSH and GPG keys → New SSH key.

4. **Tell SSH on the cluster to use that key for GitHub.** Append to `$HOME/.ssh/config` on Hoffman2:
   ```
   Host github.com
       User git
       IdentityFile ~/.ssh/id_ed25519_github
   ```
   Then test:
   ```
   ssh -T git@github.com
   ```
   You should see "Hi <you>! You've successfully authenticated..."

5. **Create the GitHub repo (private).** On github.com: New repository, private, empty (no README, no .gitignore — you're providing those). Then on the cluster:
   ```
   git remote add origin git@github.com:<you>/ancestry-pipeline.git
   ```

6. **Write a `.gitignore` BEFORE your first commit.** Data must be excluded from day one:
   ```
   cat > .gitignore <<'EOF'
   # data
   *.vcf
   *.vcf.gz
   *.vcf.bgz
   *.bcf
   *.bam
   *.cram
   *.fasta
   *.fa
   *.fai
   data/
   results/
   # job artifacts
   *.o[0-9]*
   *.e[0-9]*
   *.po[0-9]*
   *.pe[0-9]*
   # env
   .env
   __pycache__/
   *.pyc
   .ipynb_checkpoints/
   EOF
   ```

7. **First commit and push:**
   ```
   touch README.md
   git add .gitignore README.md
   git commit -m "Initial commit"
   git branch -M main
   git push -u origin main
   ```

8. **Commit cadence rule of thumb:** commit working states before you change them. Floor only — don't add branching, PRs, or anything beyond `add / commit / push`. The onboarding doc is explicit that ceremony beyond this is wasted on a 10-week single-author project.

## Proficiency check

[checks/07-git.md](../checks/07-git.md).

## Go deeper

- `git log --oneline --decorate --all` to see history at a glance.
- Add a `decisions.md` to this repo — your decision log per the onboarding doc.
- If you commit a large file by accident, **don't just `rm` it and commit** — it's still in history. `git filter-repo` or `bfg-repo-cleaner` is what you need; do it before the next push.
