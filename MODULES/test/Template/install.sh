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
### Template
################################

################################
### VARS
SPIN='/-\|'
FIND="YES"
SCRIPTS=../../../SCRIPTS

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
    install_deps ${DEBS}
fi

sleep 2;clear

### Build and Install the GNUstep Item
clear

echo -e "\nDebug status: $DEBUG"
sleep 1

STR="Purge old release";
subtitulo

echo "TODO ..."
sleep 5

#pushd . >/dev/null
#remove_ifx_app ${NAME}
#popd >/dev/null
stop

sleep 2
clear
STR="Building and installing ${NAME}"
subtitulo

pushd . >/dev/null
cd build/${REPO} || exit 1
_build || exit 1
popd >/dev/null
stop

info "All was done for ${NAME}."
sleep 2
stop
