#!/bin/bash
echo " --------------------------------------"
echo "    System monitor                     "
echo " --------------------------------------"
echo "  Display hostname.                    "
echo "---------------------------------------"
echo ""
hostnamectl
echo "    Display linux kener version        "
uname
echo "    show CPU informaiton               "
echo "---------------------------------------"
echo ""
lscpu
echo  "-------------------------------------"
echo " display CPU information               "
echo "---------------------------------------"
echo ""
free
echo "-------------------------------------"
echo "  Display disk usage                 "
echo "-------------------------------------"
echo ""
df
echo "--------------------------------------"

echo " Display system uptime                 "
echo "---------------------------------------"
echo ""
uptime

