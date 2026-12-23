#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Install ...
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS
DEBUG=${DEBUG:-NO}

if [ ! -d ${SCRIPTS} ];then
    echo -e "Bad path: main SCRIPTS folder was not found.\n"
    exit 1
fi

################################
### You must be superuser to install
sudo -v

### Dependencies
#################################
. ./DEPS.ini

if [ -n "${DEBS}" ];then
	install_deps "${DEBS}"
fi

stop
sleep 3;clear

### Build and Install the GNUstep Item
clear

echo -e "\nDebug status: $DEBUG"
sleep 1

STR="Purge old release";
subtitulo

pushd . >/dev/null
remove_ifx_fw "${ITEM_NAME}"
popd >/dev/null
stop

sleep 2
clear
STR="Building and installing ${ITEM_NAME}"
subtitulo

pushd . >/dev/null
cd build/${REPO} || exit 1
FWNAME="${ITEM_NAME}"
_build_FW || exit 1
popd >/dev/null
stop

sudo ldconfig

info "All was done for ${ITEM_NAME}."
sleep 2
stop
