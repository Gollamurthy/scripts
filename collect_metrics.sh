OUTPUT_DIR="/var/log/server-metrics"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILE="$OUTPUT_DIR/metrics_$TIMESTAMP.txt"

sudo mkdir -p "$OUTPUT_DIR"

echo "====SYSTEM METRICS COLLECTED AT $TIMESTAMP =====" > "$FILE"

echo -e "\n---CPU INFO---" >> "$FILE"

lscpu >> "$FILE"
mpstat -P ALL 1 5 >> "$FILE"

echo -e "\n---MEMORY INFO---">> "$FILE"
free -h >> "$FILE"
vmstat 1 5 >> "$FILE"

echo -e "\n---LOAD AVERAGE---">> "$FILE"
uptime>> "$FILE"

echo -e "\n---DISK I/O--">> "$FILE"
iostat -xz 1 5 >> "$FILE"
dstat --disk --io --vmstat 5 5 >> "$FILE"

echo -e "\n---FILESYSTEM USAGE---" >> "$FILE"
df -h >> "$FILE"

echo -e "\n--- NETWORK ---" >> "$FILE"
ip -s link >> "$FILE"
ifstat -t 1 5 >> "$FILE"
ss -tulnp >> "$FILE"

echo -e "\n--- TOP PROCESSES ---" >> "$FILE"
ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -20 >> "$FILE"

echo -e "\n--- KERNELLOGS ---" >> "$FILE"
dmesg | tail -50 >> "$FILE"

echo -e "\n--- SYSTEM LOGS (LAST 10 LINES) ---" >> "$FILE"
journalctl -n 100 >> "$FILE"

echo -e "\n--- CRASH DUMPS---" >> "$FILE"
ls -lh /var/crash >> "$FILE"

echo "Metrics saved to $FILE"
