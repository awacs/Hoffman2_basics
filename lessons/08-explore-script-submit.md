# Lesson 08 — Explore → script → submit

**Goal:** Internalize the "interactive → script → batch" workflow so it becomes default behavior.
**Prereqs:** Lessons 03 and 05.
**Time:** 20 min to read; internalized over weeks of practice.

## Why it matters

Most stuck students are stuck because they ran a command interactively, it worked, they ran it again with a tweak, it broke, and they no longer know which version did what. Crystallizing into a script the moment you understand the command turns the script into both the artifact and the documentation. The submission script *is* the reproducibility deliverable.

> See ["Working pattern: explore → script → submit"](../CLUSTER_ONBOARDING.md#working-pattern-explore--script--submit).

## Background

Three modes, used for three different things:

1. **`qrsh`** — interactive on a compute node. For exploration: figuring out tool flags, peeking at file shapes, debugging.
2. **A script in your repo** — the same commands, captured. Lives in the repo, gets git-committed.
3. **`qsub <script>`** — runs the script as a batch job. Detached from your shell, emails you when done (`#$ -m bea -M you@example.com`).

**Rule of thumb:** if you've run it more than twice, or it takes more than a few minutes, it should be a script you submit — not commands you type.

## Do this

Next time you find yourself typing the same command twice with small variations, stop. Open a file. Paste the command. Replace the bits that varied with variables:

```bash
#!/bin/bash
#$ -cwd
#$ -j y
#$ -l h_data=4G,h_rt=01:00:00
#$ -N my_thing

INPUT=$1
OUTPUT=$2

# Reproduce the environment the interactive session had:
module load bcftools/1.17

my_tool --input "$INPUT" --output "$OUTPUT"
```

Then:

```
git add scripts/my_thing.sh
git commit -m "Add my_thing pipeline step"
qsub scripts/my_thing.sh path/to/input path/to/output
```

The next time you need to do the same thing, you find the script. The third time, you parameterize further or convert it to an array job (lesson 09).

**The most common pitfall:** "it worked interactively but fails as a batch job." 9 times out of 10 the script forgot to reload the environment — your `module load` or `conda activate` from the interactive shell doesn't carry over to a batch job. Bake those into the script.

## Proficiency check

[checks/08-explore-script-submit.md](../checks/08-explore-script-submit.md).

## Go deeper

- Lesson 09 (array jobs) is the natural next step when "I want to run this script on 22 chromosomes" comes up.
- For email-on-finish, add `#$ -m bea -M you@example.com`. `b`=begin, `e`=end, `a`=abort. Useful for long jobs you submit overnight.
