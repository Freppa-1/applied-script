#!/bin/bash
echo "==============================================="
echo "SYSTEMINFO - LINUX"
echo "Datum och tid: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Inloggad användare: $(whoami)"
echo "==============================================="
echo ""
echo "----------Användare med aktivt shell-----------"
cat /etc/passwd | grep "sh$"
echo ""
echo "_________Information om OS & Kernel------------"
uname -a
echo ""
echo "--------------Aktiva processer-----------------"
ps
echo""
echo "-------------------Uptime----------------------"
uptime
echo ""
echo "----------Information om CPU & Minne-----------"
lscpu | grep "Model name" | sed 's/Model name:\s*/CPU: /'
echo "Minne: $(free -h)"
echo ""
echo "--------------Nätverksinformation--------------"
echo "ip-adress: $(ip a | grep "inet")"
echo "mac-adress: $(ip a | grep "ether")"
