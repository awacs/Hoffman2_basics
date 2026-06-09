#!/bin/bash
#$ -cwd
#$ -N oom_demo
#$ -l h_data=512M,h_rt=00:05:00
#$ -o $JOB_NAME.o$JOB_ID
#$ -e $JOB_NAME.e$JOB_ID

# Intentionally allocates more memory than the requested h_data=512M to trigger
# an out-of-memory kill. Used by lesson 05 to teach what an OOM looks like
# in the .e file BEFORE it happens to a real job.
#
# Submit with:
#   qsub scripts/oom_demo.sh
# Then read both:
#   cat oom_demo.o<JOBID>
#   cat oom_demo.e<JOBID>
# Post-mortem:
#   qacct -j <JOBID>

echo "About to try to allocate ~2 GB into a single Python string."
echo "h_data is 512M, so this should be killed."

python3 -c "x = 'a' * (2 * 1024 * 1024 * 1024); print('got here, allocated', len(x))"

# If you see the line below, the OOM did not fire as expected.
# That sometimes happens if Python errors with MemoryError before crossing
# h_data; lesson 05's check accepts either outcome as the lesson is the same.
echo "If you see this line, OOM did not fire."
