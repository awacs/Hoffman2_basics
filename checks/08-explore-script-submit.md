# Check 08 — Explore → script → submit

**For lesson:** [08-explore-script-submit.md](../lessons/08-explore-script-submit.md).
**Time:** 10 min for a one-pass demonstration; ongoing as a habit.

## Run

Pick a command you've typed at the prompt twice today (any one — a `samtools` call, a Python one-liner, a file conversion, whatever).

1. Open an editor, create `scripts/<name>.sh` in your project repo.
2. Add the `#!/bin/bash` shebang and minimal `#$` directives (`-cwd`, `-j y`, `-l h_data=...,h_rt=...`).
3. Move the command into the script. Parameterize the bits that varied between the two times you typed it (use `$1`, `$2`, etc., or named vars at the top).
4. Bake in any environment setup (`module load`, `conda activate`) that you'd done in your interactive shell.
5. Commit:
   ```
   git add scripts/<name>.sh && git commit -m "Add <name> script"
   ```
6. Submit:
   ```
   qsub scripts/<name>.sh <args>
   ```
7. Verify the output matches what the interactive version produced.

## Pass when

- The script in the repo reproduces what you had typed interactively.
- You can re-run it tomorrow without retyping anything.
- The output of the batch job matches your interactive output (modulo timestamps, hostnames, etc.).

## Fail modes

- **"It worked interactively but the batch job fails."** 9 times out of 10, the issue is environment: `module load`s and `conda activate`s you did manually in the shell are not loaded in the batch job. Add them to the script (step 4).
- **You can't find a command worth scripting** → you haven't done enough real work yet. Skip this check and come back to it after a day of actual research.
