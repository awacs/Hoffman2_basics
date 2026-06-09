#!/bin/bash
#$ -cwd
#$ -j y
#$ -N hello_hostname
#$ -l h_data=1G,h_rt=00:05:00
#$ -o $JOB_NAME.o$JOB_ID

# Minimal qsub demo. Submit with:
#   qsub scripts/hello_hostname.sh
# Then read the output:
#   cat hello_hostname.o<JOBID>
# The hostname printed should start with 'n' (compute node), not 'login'.

echo "Hostname:    $(hostname)"
echo "Date:        $(date)"
echo "Working dir: $(pwd)"
echo "User:        $(whoami)"
echo "Job ID:      $JOB_ID"
