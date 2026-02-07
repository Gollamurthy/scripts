#!/bin/bash
 
# 24-Hour NMON Performance Capture script

HOST="golla-virtual-machine"
DATE=$(date +"%Y%m%d")
OUTDIR="/var/log/nmon"

sudo mkdir -p "$OUTDIR"

#24 hours = 1440 minutes
#Capture every 1 minute
nmon -F "$OUTDIR/${HOST}_${DATE}.NMON" -s 60 -c 1440

#Commpress after capture
gzip "$OUTDIR/${HOST}_${DATE}.NMON"

#Delete files older than 14 days
find "$OUTDIR" -name "*.nmon.gz" -mtime +14 -delete
