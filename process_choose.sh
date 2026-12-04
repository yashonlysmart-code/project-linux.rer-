#!/bin/bash
echo "---------------------"
echo ""
echo "	    module4        "
echo ""
echo "---------------------"
#read -p "enter your choice : " choice
echo "------------------------"
echo ""
echo "display running process"
echo ""
echo "------------------------"
ps aux;
echo ""
echo "-------------------"
echo ""
echo "display running pid"
echo ""
echo "-------------------"

ps -p pid;

#please chech this once
#read -p "enter process to search" pname
#pgrep -i $pname

#please check this once
echo "show process details"
read -p "enter process id" pid
echo ps -p "$pid"
echo "show top process"
#read -p "enter top process" top
top






