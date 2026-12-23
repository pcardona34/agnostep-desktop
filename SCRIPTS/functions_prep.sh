#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
### pcardona34 @ Github
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Functions for deps management...
################################

#############################################
### Sanity check
function sanity_check
{

if [ -f /etc/os-release ] && [ -r /etc/os-release ];then
	. /etc/os-release
else
	alert "Sanity check failed on your context. Please, report this issue."
	return 1
fi

STR="Checking your environment"
subtitulo

ARCHI=`uname -a | awk '{print $10}'`
MSG="On $ID - $DEBIAN_VERSION_FULL - ${ARCHI}\nYou are welcome!\n\n"

if [ "$ID" == "$REQUIRED_OS" ] && [ "$VERSION_ID" == "$REQUIRED_RELEASE" ];then
	info "$MSG"
	echo "SANITY=YES" >> AGNOSTEP.ini
else
	alert "AGNoStep Apps Manager should not run without $REQUIRED_OS ${REQUIRED_RELEASE}.\nAborting!\n"
	return 1
fi
}

#############################################
### Debian update
function debian_update
{

clear
info "It is time to have a cup of tea or coffee. ;-)"

STR="Updating Debian OS"
subtitulo

printf "Updating...\n"

if $(which -s apt);then
	sudo apt update
	sudo apt -y upgrade
	sudo apt autoremove -y &>/dev/null
	ok "Done"
	sleep 2
	clear
else
	alert "System Package Manager not found."
	exit 1
fi
}
### End of Debian update
#############################################

#############################################
### Debian dependencies
### Syntax:
### install_debs "LIST"

function install_debs
{
LIST="${1}"
if [ -z "${LIST}" ];then
    alert "You should not call an empty list."
    exit 1
fi

OPTIONS="--no-show-upgraded --no-upgrade --yes"
clear
STR="Installing Dependencies"
subtitulo

for DEP in $(echo "${LIST}")
do
    sudo apt-get ${OPTIONS} install "${DEP}" &>/dev/null
    if [ $? -ne 0 ];then
	    alert "ERROR: a dependency was not resolved.\nAborting!!!" | tee -a $LOG
	    warning "You must resolve this dependency trap. Then execute again:\n\n\t ${0}\n\n"
	    exit 1
    else
        printf "${DEP}: "; green "done"; printf ".\n"
    fi
done
ok "\nAll was done for Debian dependencies"
}

#############################################
### SPEC Raspberry Pi
### Is the current hardware a Raspberry Pi
### If yes, it has a specific Device Tree

function is_hw_rpi
{
### By default global RPI has been set to 1: no RPI
### Arm architecture 64 bit?
ARCH=`uname -m`
printf "Architecture: ${ARCH}\n"

if [ "$ARCH" == "aarch64" ];then
	if [ -f /sys/firmware/devicetree/base/model ];then
		MODEL=`head --bytes=-1 /proc/device-tree/model`
		echo "$MODEL" | grep -e "Raspberry Pi" &>/dev/null
		if [ $? -eq 0 ];then
			printf "Your model is a RPI: $MODEL\n"
			RPI=0
			return 0
		else
			printf "Not a Raspberry Pi.\n"
			return 1
		fi
	else
		printf "Model: no Device Tree Model info\n"
	    return 1
	fi
else
	return 1
fi
}

################################################
### SPEC Apple computer
### Is the current hardware an Apple one?
### If yes, it must return the key word apple

function is_hw_apple
{
if [ -f /sys/class/dmi/id/sys_vendor ] && [ -f /sys/class/dmi/id/product_name ];then
	VENDOR=$(cat /sys/class/dmi/id/sys_vendor)
	PRODUCT=$(cat /sys/class/dmi/id/product_name)
	if [ -n "$VENDOR" ] && [ "$VENDOR" == "Apple Inc." ] && [ -n "$PRODUCT" ] && [ "$PRODUCT" == "MacBookPro6,2" ];then
    		printf "This is an Apple ${PRODUCT}.\n"
    		APPLE=0
			return 0
	else
    		printf "Not a known Apple computer.\n"
    		printf "You may help to improve this script: functions_prep.sh\n"
	        return 1
	fi
else
	return 1
fi
}
