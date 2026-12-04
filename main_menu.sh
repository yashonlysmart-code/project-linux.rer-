#!/bin/bash




# COLORS
###############################################################################

BLACK='\033[0;30m'
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[1;37m'

NC='\033[0m'        # No Color


echo " ----------------------------------------------"
echo ""
echo ""
echo -e "${CYAN} 	Project-Linux                ${NC}"
echo ""
echo ""
echo " ----------------------------------------------"

echo ""

echo -e "${RED} Hello Welcome to Project Linux .  ${NC}"
echo ""

echo -e "${YELLOW} 1. File Management Utility ${NC}"
echo -e "${YELLOW} 2. Network Management Utility ${NC}"
echo -e "${YELLOW} 3. Backup & Restore Utility ${NC}"
echo -e "${YELLOW} 4. Process Management Utility ${NC}"
echo -e "${YELLOW} 5. System Monitoring Utility ${NC}"
echo -e "${YELLOW} 6. Security Checker Utility ${NC}"

echo ""

read -p " Please choose one option to proceed : " ans

echo ""

if [ $ans = "1" ]; then

	#echo " Yes WOrking "
	bash file_choose.sh

elif [ $ans = "2" ]; then 

	bash networktookit.sh


elif [ $ans = "3" ]; then

        bash backup-utility.sh

elif [ $ans = "4" ]; then

        bash process_choose.sh

elif [ $ans = "5" ]; then

        bash systemmoniter.sh

elif [ $ans = "6" ]; then

        bash security-checker.sh

else
	echo " Please Choose valid option !"

fi 


