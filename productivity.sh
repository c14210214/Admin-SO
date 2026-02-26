#!/bin/bash

# ====================
# PRODUCTIVITY TOOL
# ====================
echo ""
echo "SYSTEM INFORMATION"
echo ""

echo "Hostname : $(hostname)"
echo "User : $(whoami)"
echo "Date : $(date)"
echo "Uptime : $(uptime -p)"
echo "Memory Usage :"
free -h
echo "Disk Usage :"
df -h | grep '^/dev/'
echo ""

echo "==============="
echo "FILE PRODUCTIVITY"
echo "=================="

BACKUP_DIR="$HOME/backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p $BACKUP_DIR

echo "Backup directory dibuat di: $BACKUP_DIR"

TXT_FILES=$(ls *.txt 2>/dev/null)

if [ -z "$TXT_FILES" ]; then
	echo "Tidak ada file .txt untuk dibackup."
else
	cp *.txt $BACKUP_DIR
	echo "File .txt berhasil dibackup."
fi

TOTAL_FILES=$(ls | wc -l)
echo "Jumlah file di direktori ini: $TOTAL_FILES"

echo ""
echo "Proses Selesai"
echo "============================"
