report="System_health_report.txt"
Email="brindhvtg005@gmail.com"

echo "==================SYSTEM HEALTH REPORT===============" 
echo "Date & Time:" 
date
echo ""

usage=$(df / |awk 'NR==2 {print $5}'|sed 's/%//')
if [ "$useage" -gt 80 ]; 
then
echo "Disk useage is above 80%"
else
echo "Disk useage is normal"
fi

echo ""
echo "system uptime"
uptime

echo ""
echo "Memory usage"
free -h


echo ""
echo "Disk monitoring"
df -h

mail -s "System Health Report" "$email"
echo "Report generated and email sendt"
