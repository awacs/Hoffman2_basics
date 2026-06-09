#!/bin/bash
#$ -cwd
#$ -j y
#$ -N array_template
#$ -l h_data=1G,h_rt=00:05:00
#$ -t 1-5
#$ -o $JOB_NAME.o$JOB_ID.$TASK_ID

# Array job template. Submit once; the scheduler runs N sub-tasks in parallel.
#
# Submit with:
#   qsub scripts/array_template.sh             # uses -t 1-5 from the header
# Or override the range on the command line:
#   qsub -t 1-22 scripts/array_template.sh
#
# Each sub-task gets its own .o<JOBID>.<TASK> file. $SGE_TASK_ID is the
# current task's number.
#
# In a real script, use $SGE_TASK_ID to pick a chromosome, sample, file, etc.

echo "Hostname:    $(hostname)"
echo "Job:         $JOB_ID"
echo "Task:        $SGE_TASK_ID"
echo "Date:        $(date)"

# Example: pretend each task is processing a chromosome.
CHR=$SGE_TASK_ID
echo "Would process: chr${CHR}"

sleep 5
echo "Task $SGE_TASK_ID done."
