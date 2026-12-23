#!/bin/bash

####################################################
### AGNoStep  Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

####################################################
## standard configure and build app function
####################################################

function _build
{
DEBUG=${DEBUG:-NO}
SYSTOOLS=$(gnustep-config --variable=GNUSTEP_SYSTEM_TOOLS)
if [ -z "$SYSTOOLS" ];then
    alert "Your GNUstep System Path is misconfigured! Aborting."
    exit 1
fi

if [ -z ${APPNAME} ];then
	alert "The Application Name is misconfigured. Aborting!"
    exit 1
fi

if [ -f configure ];then
        printf "Configuring...\n"
        if [ "$DEBUG" == "YES" ];then
            ./configure ${CONFIG_ARGS}
            printf "Building...\n"
        else
            ./configure ${CONFIG_ARGS} &>>$LOG &
            PID=$!
            spinner
            printf "\rBuilding...\n"
        fi
else
        printf "Building...\n"
fi

if [ "$DEBUG" == "YES" ];then
    if [ -z "$DLOG" ];then
        make ${BUILD_ARGS} || exit 1
    else
        printf "Look at ${DLOG}...in `pwd`\n\n"
        make ${BUILD_ARGS} &>$DLOG || exit 1
    fi
else
    make ${BUILD_ARGS} &>>$LOG &
    PID=$!
    spinner
fi

printf "\rInstalling...\n"
if [ "$DEBUG" == "YES" ];then
   sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install
    ok "Done"
else
    sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
    #env PATH="$PATH:${SYSTOOLS}"
    PID=$!
    spinner
    ok "\rDone"
fi

### Cleaning
sudo chown -fR $USER:$USER . &>/dev/null
make clean &>/dev/null

### Updating services
### This is namely needed for Launcher

printf "Updating services...\n"	
make_services
ok "Done"

if [ "$CHECK" == "YES" ];then
	check ${APPNAME}
fi

}

##################################################
## Special case: test apps
## Those lack of a 'make install'
##################################################

function _build_test()
{

if [ -z ${APPNAME} ];then
	alert "The application is misconfigured. Aborting!"
fi

if [ -f configure ];then
        printf "Configuring...\n"
        ./configure ${CONFIG_ARGS} &>>$LOG &
        PID=$!
        spinner
        printf "\rBuilding...\n"
else
        printf "Building...\n"
fi

make ${BUILD_ARGS} &>>$LOG &
PID=$!
spinner

printf "\rInstalling...\n"
sudo -E cp -a ${APPNAME} ${INSTALL_DIR}/ &>>$LOG &
PID=$!
spinner

#make_services

### Cleaning
sudo chown -fR $USER:$USER . &>/dev/null
make clean &>/dev/null

ok "\rDone"

cd $_PWD

check ${APPNAME}

}


###################################################
### Building Frameworks / Libs
###################################################

function _build_FW
{

if [ -z "${FWNAME}" ];then
	alert "The Name of Framework is misconfigured. Aborting!"
    exit 1
fi

if [ -f configure ];then
    printf "Configuring...\n"

    if [ "$DEBUG" == "YES" ];then
        ./configure ${CONFIG_ARGS}
        printf "Building...\n"
    else
        ./configure ${CONFIG_ARGS} &>>$LOG &
        PID=$!
        spinner
        printf "\rBuilding...\n"
    fi
else
        printf "Building...\n"
fi

if [ "$DEBUG" == "YES" ];then
    make
    printf "Installing...\n"
else
    make &>>$LOG &
    PID=$!
    spinner
    printf "\rInstalling...\n"
fi

if [ "$DEBUG" == "YES" ];then
    sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install
else
    sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
    PID=$!
    spinner
fi

### Cleaning
sudo chown -fR $USER:$USER . &>/dev/null
make clean &>/dev/null

cd $_PWD

ok "\rDone"

case "${FWNAME}" in
"Renaissance")
	check_lib "Renaissance"
    check "GSMarkupBrowser";;
*)
    check_framework "${FWNAME}" || check_lib "${FWNAME}"
esac

sudo ldconfig
}

###################################################
### Building Themes
###################################################

function _build_Theme
{

if [ -z ${APPNAME} ];then
	alert "The Name of the THEME is misconfigured. Aborting!"
    exit 1
fi

if [ -f configure ];then
        printf "Configuring...\n"
        ./configure ${CONFIG_ARGS} &>>$LOG &
        PID=$!
        spinner
        printf "\rBuilding...\n"
else
        printf "Building...\n"
fi

make &>>$LOG &
PID=$!
spinner

printf "\rInstalling...\n"
sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
PID=$!
spinner

### Cleaning
make clean &>/dev/null

ok "\rDone"

cd $_PWD

check_THEME ${APPNAME}

}




