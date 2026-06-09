#!/bin/bash
#$ -cwd
#$ -N walltime_demo
#$ -l h_data=1G,h_rt=00:01:00
#$ -o $JOB_NAME.o$JOB_ID
#$ -e $JOB_NAME.e$JOB_ID

# Intentionally exceeds h_rt=00:01:00 by sleeping for 5 minutes.
# UGE will kill the job at the 1-minute mark. Used by lesson 05 to teach
# what a walltime kill looks like.
#
# Submit with:
#   qsub scripts/walltime_demo.sh
# Wait ~2 minutes, then:
#   cat walltime_demo.e<JOBID>
#   qacct -j <JOBID>          # shows failed/exit_status

echo "Sleeping for 300s; h_rt is 60s, so this WILL be killed at the 1-minute mark."
sleep 300

# If you see this line, h_rt did not enforce. (Should not happen.)
echo "If you see this line, h_rt did not enforce as expected."
