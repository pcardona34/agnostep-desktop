#!/bin/bash

####################################################
### AGNoStep Desktop
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Functions to remove item
################################

function remove_ifx_app
{
APPNAME="$1"
if [ -z "$1" ];then
	exit 1
fi

pushd . >/dev/null
DIR_APP=$(gnustep-config --variable=GNUSTEP_LOCAL_APPS)

if [ -d ${DIR_APP} ];then
    cd $DIR_APP || exit 1
    find . -name "${APPNAME}.app" -print | xargs sudo rm -r -f
    if [ $? -eq 0 ];then
    	printf "\t $APPNAME Bundle was removed.\n"
    fi
fi
popd >/dev/null

pushd . >/dev/null
DIR_TOOLS=$(gnustep-config --variable=GNUSTEP_LOCAL_TOOLS)

if [ -d ${DIR_TOOLS} ];then
    cd ${DIR_TOOLS} || exit 1
    find . -name "${APPNAME}*" -print | xargs sudo rm -f
    if [ $? -eq 0 ];then
	    printf "\t $APPNAME link was also removed.\n"
    fi
fi
popd >/dev/null

ok "- Purge was done"
}

function remove_ifx_fw
{
FWNAME="$1"
if [ -z "$1" ];then
	exit 1
fi

pushd . >/dev/null
DIR_LIB=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARY)

if [ -d ${DIR_LIB}/Frameworks ];then
    cd ${DIR_LIB}/Frameworks || exit 1
    find . -wholename "${FWNAME}.framework" -print | xargs sudo rm -r -f
    if [ $? -eq 0 ];then
	    printf "\t $FWNAME bundle was removed.\n"
    fi
fi
popd >/dev/null


pushd . >/dev/null
DIR_LIBS=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARIES)
if [ -d ${DIR_LIBS} ];then
    cd ${DIR_LIBS} || exit 1
    find . -wholename "lib${FWNAME}.*" -print | xargs sudo rm -f
    if [ $? -eq 0 ];then
    	printf "\t $FWNAME Lib was removed.\n"
    fi
fi
popd >/dev/null

ok "- Purge was done"
}



