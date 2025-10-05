#!/bin/bash

#############################################
# Server Statistics Analysis Script
# Author: System Administrator
# Description: Analyzes basic server performance stats
#############################################

# Color codes for better readability
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Function to print section headers
print_header() {
    echo -e "\n${CYAN}========================================${NC}"
    echo -e "${CYAN}$1${NC}"
    echo -e "${CYAN}========================================${NC}"
}

# Function to print subheaders
print_subheader() {
    echo -e "\n${BLUE}--- $1 ---${NC}"
}

#############################################
# SYSTEM INFORMATION (Stretch Goal)
#############################################
print_header "SYSTEM INFORMATION"

# Hostname
echo -e "${GREEN}Hostname:${NC} $(hostname)"

# OS Version
if [ -f /etc/os-release ]; then
    OS_NAME=$(grep -w "PRETTY_NAME" /etc/os-release | cut -d'"' -f2)
    echo -e "${GREEN}OS:${NC} $OS_NAME"
elif [ -f /etc/redhat-release ]; then
    echo -e "${GREEN}OS:${NC} $(cat /etc/redhat-release)"
else
    echo -e "${GREEN}OS:${NC} $(uname -s) $(uname -r)"
fi

# Kernel Version
echo -e "${GREEN}Kernel:${NC} $(uname -r)"

# Uptime
UPTIME=$(uptime -p 2>/dev/null || uptime | awk '{print $3,$4}')
echo -e "${GREEN}Uptime:${NC} $UPTIME"

# Current Date and Time
echo -e "${GREEN}Date:${NC} $(date '+%Y-%m-%d %H:%M:%S %Z')"

#############################################
# SYSTEM LOAD AVERAGE (Stretch Goal)
#############################################
print_subheader "Load Average"
LOAD_AVG=$(uptime | awk -F'load average:' '{print $2}')
echo -e "${GREEN}Load Average (1m, 5m, 15m):${NC}$LOAD_AVG"

#############################################
# CPU USAGE
#############################################
print_header "CPU USAGE"

# Get CPU usage
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d'%' -f1)
CPU_USAGE=$(echo "100 - $CPU_IDLE" | bc 2>/dev/null || awk "BEGIN {print 100 - $CPU_IDLE}")

echo -e "${GREEN}Total CPU Usage:${NC} ${YELLOW}${CPU_USAGE}%${NC}"

# CPU cores
CPU_CORES=$(nproc)
echo -e "${GREEN}CPU Cores:${NC} $CPU_CORES"

#############################################
# MEMORY USAGE
#############################################
print_header "MEMORY USAGE"

# Get memory statistics
TOTAL_MEM=$(free -h | grep Mem | awk '{print $2}')
USED_MEM=$(free -h | grep Mem | awk '{print $3}')
FREE_MEM=$(free -h | grep Mem | awk '{print $4}')
AVAILABLE_MEM=$(free -h | grep Mem | awk '{print $7}')

# Get memory percentage
MEM_PERCENTAGE=$(free | grep Mem | awk '{printf("%.2f"), $3/$2 * 100.0}')

echo -e "${GREEN}Total Memory:${NC} $TOTAL_MEM"
echo -e "${GREEN}Used Memory:${NC} $USED_MEM"
echo -e "${GREEN}Free Memory:${NC} $FREE_MEM"
echo -e "${GREEN}Available Memory:${NC} $AVAILABLE_MEM"
echo -e "${GREEN}Memory Usage:${NC} ${YELLOW}${MEM_PERCENTAGE}%${NC}"

# Memory bar visualization
MEM_BAR_FILLED=$(printf "%.0f" $(echo "$MEM_PERCENTAGE / 2" | bc -l 2>/dev/null || awk "BEGIN {print $MEM_PERCENTAGE / 2}"))
MEM_BAR_EMPTY=$((50 - MEM_BAR_FILLED))
echo -ne "${GREEN}Usage Bar:${NC} ["
printf "%${MEM_BAR_FILLED}s" | tr ' ' '#'
printf "%${MEM_BAR_EMPTY}s" | tr ' ' '-'
echo "] ${MEM_PERCENTAGE}%"

# Swap information
SWAP_TOTAL=$(free -h | grep Swap | awk '{print $2}')
SWAP_USED=$(free -h | grep Swap | awk '{print $3}')
SWAP_FREE=$(free -h | grep Swap | awk '{print $4}')

print_subheader "Swap Memory"
echo -e "${GREEN}Total Swap:${NC} $SWAP_TOTAL"
echo -e "${GREEN}Used Swap:${NC} $SWAP_USED"
echo -e "${GREEN}Free Swap:${NC} $SWAP_FREE"

#############################################
# DISK USAGE
#############################################
print_header "DISK USAGE"

echo -e "${GREEN}Filesystem Usage:${NC}"
df -h | grep -vE '^Filesystem|tmpfs|cdrom|loop' | awk '
BEGIN {
    printf "%-25s %-10s %-10s %-10s %-10s %s\n", "Filesystem", "Size", "Used", "Available", "Use%", "Mounted"
    printf "%-25s %-10s %-10s %-10s %-10s %s\n", "----------", "----", "----", "---------", "----", "-------"
}
{
    printf "%-25s %-10s %-10s %-10s %-10s %s\n", $1, $2, $3, $4, $5, $6
}'

# Total disk usage summary
print_subheader "Disk Summary"
TOTAL_DISK=$(df -h --total | grep total | awk '{print $2}')
USED_DISK=$(df -h --total | grep total | awk '{print $3}')
FREE_DISK=$(df -h --total | grep total | awk '{print $4}')
DISK_PERCENTAGE=$(df -h --total | grep total | awk '{print $5}')

echo -e "${GREEN}Total Disk Space:${NC} $TOTAL_DISK"
echo -e "${GREEN}Used Disk Space:${NC} $USED_DISK"
echo -e "${GREEN}Free Disk Space:${NC} $FREE_DISK"
echo -e "${GREEN}Disk Usage:${NC} ${YELLOW}${DISK_PERCENTAGE}${NC}"

#############################################
# TOP 5 PROCESSES BY CPU USAGE
#############################################
print_header "TOP 5 PROCESSES BY CPU USAGE"

echo -e "${GREEN}Processes consuming the most CPU:${NC}"
ps aux --sort=-%cpu | head -6 | awk '
BEGIN {
    printf "%-10s %-10s %-10s %-10s %s\n", "USER", "PID", "%CPU", "%MEM", "COMMAND"
    printf "%-10s %-10s %-10s %-10s %s\n", "----", "---", "----", "----", "-------"
}
NR>1 {
    printf "%-10s %-10s %-10s %-10s %s\n", $1, $2, $3, $4, $11
}'

#############################################
# TOP 5 PROCESSES BY MEMORY USAGE
#############################################
print_header "TOP 5 PROCESSES BY MEMORY USAGE"

echo -e "${GREEN}Processes consuming the most Memory:${NC}"
ps aux --sort=-%mem | head -6 | awk '
BEGIN {
    printf "%-10s %-10s %-10s %-10s %s\n", "USER", "PID", "%CPU", "%MEM", "COMMAND"
    printf "%-10s %-10s %-10s %-10s %s\n", "----", "---", "----", "----", "-------"
}
NR>1 {
    printf "%-10s %-10s %-10s %-10s %s\n", $1, $2, $3, $4, $11
}'

#############################################
# LOGGED IN USERS (Stretch Goal)
#############################################
print_header "LOGGED IN USERS"

LOGGED_USERS=$(who | wc -l)
echo -e "${GREEN}Number of logged in users:${NC} $LOGGED_USERS"

if [ $LOGGED_USERS -gt 0 ]; then
    echo -e "\n${GREEN}Current Users:${NC}"
    who | awk '{printf "  %-15s %-15s %s %s\n", $1, $2, $3, $4}'
fi

#############################################
# FAILED LOGIN ATTEMPTS (Stretch Goal)
#############################################
print_header "FAILED LOGIN ATTEMPTS"

# Check if lastb is available and user has permission
if command -v lastb &> /dev/null; then
    FAILED_LOGINS=$(sudo lastb -F 2>/dev/null | grep -v "^$" | grep -v "^btmp" | wc -l)
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}Total failed login attempts:${NC} ${RED}${FAILED_LOGINS}${NC}"
        
        if [ $FAILED_LOGINS -gt 0 ]; then
            echo -e "\n${GREEN}Recent failed login attempts (last 10):${NC}"
            sudo lastb -F -n 10 2>/dev/null | head -10
        fi
    else
        echo -e "${YELLOW}Note: Run with sudo to view failed login attempts${NC}"
    fi
else
    echo -e "${YELLOW}lastb command not available on this system${NC}"
fi

#############################################
# NETWORK STATISTICS (Stretch Goal)
#############################################
print_header "NETWORK INFORMATION"

# IP Addresses
echo -e "${GREEN}IP Addresses:${NC}"
hostname -I 2>/dev/null | tr ' ' '\n' | head -3 | awk '{print "  " $1}'

# Active network connections
ESTABLISHED_CONN=$(netstat -an 2>/dev/null | grep ESTABLISHED | wc -l)
echo -e "\n${GREEN}Established Connections:${NC} $ESTABLISHED_CONN"

#############################################
# FOOTER
#############################################
print_header "STATS COLLECTION COMPLETED"
echo -e "${GREEN}Report generated at:${NC} $(date '+%Y-%m-%d %H:%M:%S')\n"
