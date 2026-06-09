#!/bin/bash
# Open an interactive session on a compute node with sensible defaults.
#
# Usage:
#   ./interactive.sh [memory] [walltime] [cores]
#
#   memory    default 4G        (per-core, e.g. 4G, 8G)
#   walltime  default 02:00:00  (HH:MM:SS, hard limit)
#   cores    default 1
#
# Examples:
#   ./interactive.sh                 # 1 core, 4G, 2h
#   ./interactive.sh 8G 04:00:00     # 1 core, 8G, 4h
#   ./interactive.sh 4G 02:00:00 4   # 4 cores, 4G/core = 16G total, 2h
#
# Useful as a step into a qrsh session for lesson 04's VS Code workflow.

MEM=${1:-4G}
WALL=${2:-02:00:00}
CORES=${3:-1}

if [ "$CORES" -gt 1 ]; then
    exec qrsh -l h_data="${MEM}",h_rt="${WALL}" -pe shared "${CORES}"
else
    exec qrsh -l h_data="${MEM}",h_rt="${WALL}"
fi
