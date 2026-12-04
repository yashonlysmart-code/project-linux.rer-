#!/bin/bash
echo "--------------------------"
echo ""
echo "    Disply ip addresses   " 
echo ""
echo "-------------------------"
echo ""
ipconfig 
echo ""
echo ""
echo "-------------------------------"
echo ""
echo " checking internet connectivity"
echo ""
echo " -------------------------------"
echo ""
echo ""
ping 8.8.8.8
echo ""
echo " ---------------------------------"
echo ""
echo " ping a specified hostname or ip "
echo ""
echo " ---------------------------------"
echo ""

read -p " Enter Hostname or IP to ping ; " ip
	
	ping $ip

echo ""
echo " -----------------------------"
echo ""
echo "   Display rounting table     " 
echo ""
echo " -------------------------------"
echo ""
ip route
#echo" --------------------------------"
#echo "  display DNS configuration     "  
#echo "--------------------------------"
#echo ""
#resolvectl

