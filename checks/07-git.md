# Check 07 — Git on the cluster

**For lesson:** [07-git-on-cluster.md](../lessons/07-git-on-cluster.md).
**Time:** 5 min.

## Run

```
cd $HOME/projects/ancestry-pipeline
pwd                           # should start with /u/home/, NOT /u/scratch/
git remote -v                 # should show github.com:<you>/...
git status                    # should be clean (or only files you intend)
touch test.vcf
git status                    # test.vcf must NOT appear in the list
rm test.vcf
ssh -T git@github.com         # should greet you by GitHub username
```

## Pass when

- `pwd` is inside `$HOME`, not `$SCRATCH`.
- `git remote -v` shows your private GitHub repo for both fetch and push.
- After `touch test.vcf`, `git status` does **not** list `test.vcf` as untracked (the `.gitignore` is working).
- `ssh -T git@github.com` prints "Hi <you>! You've successfully authenticated..."

## Fail modes

- **Repo is on `$SCRATCH`** → move it: `mv $SCRATCH/.../ancestry-pipeline $HOME/projects/` and re-add the remote. Do this BEFORE the next maintenance window.
- **`test.vcf` shows in `git status`** → `.gitignore` is wrong or wasn't committed. Verify `.gitignore` exists, is committed, and contains `*.vcf`.
- **`ssh -T git@github.com` fails** → either the GitHub SSH key isn't in your GitHub account (Settings → SSH and GPG keys), or your `~/.ssh/config` on Hoffman2 doesn't point `Host github.com` at the right `IdentityFile`. Re-do lesson 07 steps 3–4.
