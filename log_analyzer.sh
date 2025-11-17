#!/bin/bash


if [ -f /var/log/syslog ]; then
	log_file="/var/log/syslog"
elif [ -f /var/log/messages ]; then
	log_file="/var/log/messages"
else
	echo "No standard log file found. Using journalctl."
	journalctl --no-pager --since "1 day ago" > temp_journal.log 2>/dev/null
	log_file="temp_journal.log"
fi

if [ ! -r "$log_file" ]; then
	echo "Permission denied! Run using: sudo bash log_analyzer.sh"
	exit 1
fi




cyan="\033[36m"
red="\033[31m"
yellow="\033[33m"
green="\033[32m"
blue="\033[34m"
reset="\033[0m"



echo -e "${cyan}"
echo "==== Log Analyzer Tool ===="
echo -e "${cyan}"

if [ ! -f "$log_file" ]; then
	echo -e "${red}log file not found!${reset}"
	exit 1
fi

error_count=$(tail -n 10000 $log_file | grep -i "error" | wc -l)
warning_count=$(tail -n 10000 $log_file | grep -i "warning" | wc -l)
info_count=$(tail -n 10000 $log_file | grep -i "info" | wc -l)


echo -e "${red}Total Errors found: $error_count${reset}"
echo -e "${yellow}Total Warnings found: $warning_count${reset}"
echo -e "${green}Total Info Logs found: $info_count${reset}"


echo ""
echo -e "${blue}Detaild Error Logs saved in error_log_report.txt${reset}"
grep -i "error" $log_file > error_log_report.txt

echo ""
echo -e "${cyan}Log Analysis Completed!${reset}"
