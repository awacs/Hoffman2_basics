# Check 02 — Linux essentials

**For lesson:** [02-linux-essentials.md](../lessons/02-linux-essentials.md).
**Time:** 10 min.

## Run

SSH into Hoffman2. Then, without looking back at the lesson, do all five:

1. Make a file `notes.txt` in `$HOME` containing two lines of your choice.
2. Append a third line without overwriting the first two.
3. Count the lines (should be 3).
4. Find every `.txt` file under `$HOME` whose name contains `notes` (use `find`).
5. Remove the file.

## Pass when

- All five steps work end-to-end.
- You used pipes or redirection somewhere (`>`, `>>`, or `|`).
- After step 5, `ls $HOME/notes.txt` returns "No such file or directory".

## Fail modes

If you needed to look up basic syntax for more than one step, redo lesson 02 — the goal is fluency, not memorization of one command. You'll be in a shell for the next 10 weeks; the time invested here pays back daily.
