# Lesson 02 — Linux essentials refresher

**Goal:** Move around the filesystem, read and edit files, and run commands without a GUI.
**Prereqs:** Lesson 01.
**Time:** 45 min.

## Why it matters

The entire cluster is a Linux shell. Every job script you write, every log you read, every dataset you wrangle — it all happens through these commands. If you can't navigate without thinking, every later lesson takes 3× longer, and you'll be afraid of the terminal exactly when you most need it (debugging a job that died at 3am).

## Background

Hoffman2 runs `bash` by default. Three filesystem locations matter (full details in lesson 06):
- `$HOME` — your home directory; backed up; small quota. Your code lives here.
- `$SCRATCH` — temporary working space; **wiped on maintenance**; large but ephemeral. Job outputs live here while a job runs.
- Project space (under `/u/project/<group>` or similar) — for shared data and large files.

## Do this

All from a login node (after `ssh hoffman2`):

1. **Navigation and inspection:**
   ```
   pwd                          # where am I?
   cd $HOME && pwd
   cd $SCRATCH && pwd
   ls -la                       # list with sizes, hidden files
   du -sh ~                     # disk used by your home
   df -h .                      # disk free on current filesystem
   ```

2. **Files:**
   ```
   cd $HOME
   touch hello.txt
   echo "first line" > hello.txt
   echo "second line" >> hello.txt
   cat hello.txt
   less hello.txt               # q to quit
   head -1 hello.txt
   tail -1 hello.txt
   wc -l hello.txt
   ```

3. **Pipes and redirection:**
   ```
   ls /usr/bin | wc -l
   cat hello.txt | grep "first"
   ls /usr/bin > /tmp/binlist.txt
   ```

4. **Find and grep:**
   ```
   find $HOME -name "*.txt"
   grep -r "first" $HOME 2>/dev/null
   ```

5. **Edit a file from the terminal.** Pick one editor and stick with it for day 1:
   - `nano hello.txt` — Ctrl-O save, Ctrl-X exit. Easiest.
   - `vim hello.txt` — `i` to insert, Esc then `:wq` to save+quit. Steeper, but worth it long-term.

6. **Clean up:**
   ```
   rm hello.txt
   ```

## Proficiency check

[checks/02-linux.md](../checks/02-linux.md).

## Go deeper

- The Missing Semester of Your CS Education (MIT): https://missing.csail.mit.edu/
- `man bash` (long, but searchable with `/`)
- VS Code Remote (lesson 04) gives you a familiar editor, but you should be able to fall back to `nano` or `vim` when nothing else works — that's the point of doing this lesson first.
