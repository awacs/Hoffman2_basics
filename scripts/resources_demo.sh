#!/bin/bash
#$ -cwd
#$ -j y
#$ -N resources_demo
#$ -l h_data=2G,h_rt=00:10:00
#$ -pe shared 2
#$ -o $JOB_NAME.o$JOB_ID

# Demonstrates an explicit resource request:
#   2 cores  (-pe shared 2)
#   2G per core (-l h_data=2G)  =>  ~4G total
#   10-minute walltime cap (-l h_rt=00:10:00)
#
# Submit with:
#   qsub scripts/resources_demo.sh
# Inspect with:
#   qstat -j <JOBID>           # what the scheduler granted
#   cat resources_demo.o<JOBID>

echo "Hostname:               $(hostname)"
echo "Slots granted (NSLOTS): $NSLOTS"
echo "Memory per slot:        2G   (total ~$((NSLOTS * 2))G)"
echo "Walltime cap:           00:10:00"
echo "Working dir:            $(pwd)"
echo "---"
echo "Sleeping 30s to hold the slot..."
sleep 30
echo "Done."
