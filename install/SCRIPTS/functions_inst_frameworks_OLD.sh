#!/bin/bash

####################################################
### A G N o S t e p  -  Desktop - by Patrick Cardona
### pcardona34 @ Github
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Functions for Install Frameworks
################################

UTD=${UTD:-u}

############## - D - ########################

##########################################################################
## DBusKit
function install_dbuskit
{
clear
AQUI=$(pwd)
FWNAME="DbusKit"
HUB="https://github.com"
OWNER="gnustep"
TARBALL="0.1.1.tar.gz"
TARPATH="libs-dbuskit/archive/refs/tags"
REPO="libs-dbuskit"
PATCH_DIR=$_PWD/RESOURCES/PATCHES
PATCH=no-gc-macros.patch

STR="$FWNAME"
subtitulo

######################################################
### Dependencies
STR="Dependencies"
subtitulo

sudo apt -y install libdbus-1-dev libdbus-1-3
ok "Done"
sleep 2
clear

cd ../build || exit 1

subtitulo
printf "Fetching...\n"

if [ "$UTD" == "u" ];then
    if [ -d ${REPO} ];then
        rm -fR ${REPO}
    fi
    git clone ${HUB}/${OWNER}/${REPO}
    cd ${REPO} || exit 1
else
    if [ ! -d libs-dbuskit-0.1.1 ];then
        fetch https://github.com/gnustep/libs-dbuskit/archive/refs/tags/0.1.1.tar.gz
        gunzip --force 0.1.1.tar.gz
        tar xf 0.1.1.tar && rm 0.1.1.tar && rm 0.1.1.tar
    fi

    cd libs-dbuskit-0.1.1 || exit 1

    echo "To avoid the config.guess type error:"
    echo "We must update config.guess... and  config.sub"

    wget -O config.guess 'https://git.savannah.gnu.org/gitweb/?p=config.git;a=blob_plain;f=config.guess;hb=HEAD'
    wget -O config.sub 'https://git.savannah.gnu.org/gitweb/?p=config.git;a=blob_plain;f=config.sub;hb=HEAD'
fi

STR="$FWNAME"
clear;subtitulo
ok "${FWNAME}: fetched"

### Configuring
printf "Configuring\n"
chmod +x configure

if [ -f ${AQUI}/SCRIPTS/env_modern.txt ];then
    ./configure --disable-libclang &>>$LOG &
else
    . ${AQUI}/SCRIPTS/env_modern.sh || exit 1
    ./configure &>>$LOG &
fi
PID=$!
spinner
ok "\rDone"

if [ ! "$UTD" == "u" ];then
    ### A patch must be applied (thanks to Yavor Doganov, Debian GNUstep maintainer)

    cd Source
    if [ ! -f $PATCH_DIR/$PATCH ];then
        fetch https://sources.debian.org/data/main/d/dbuskit/0.1.1-14/debian/patches/no-gc-macros.patch
    else
        cp $PATCH_DIR/$PATCH ./
    fi
    patch --forward -u DKNotificationCenter.m --input=no-gc-macros.patch
    cd ..

    ok "Done"
fi

### Building
printf "Building\n"
make nonstrict=yes &>>$LOG &
PID=$!
spinner
ok "\rDone"

### Installing
printf "Installing\n"
if [ "$DEBUG" == "yes" ];then
   sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install
    ok "Done"
else
    sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
    PID=$!
    spinner
    ok "\rDone"
fi

PATH_LIBS=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARIES)
if [ -f ${PATH_LIBS}/libDBusKit.so ];then
	sudo ldconfig
	info "The Framework DBusKit was successfully installed."
else
	alert "Please check the installation of DBusKit!"
fi
sleep 3

cd $_PWD
}

### End of DbusKit
###############################


##################################
## PDFKit: done
function install_pdfkit
{
clear

FWNAME="PDFKit"
#CONFIG_ARGS="--enable-a4-paper"

cd ../build || exit 1

STR="$FWNAME"
subtitulo

printf "Fetching...\n"
if [ -d PDFKit ];then
	cd PDFKit
	svn update
else
	svn co svn://svn.savannah.nongnu.org/gap/trunk/libs/PDFKit
	cd PDFKit || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}
}
### End of PDFKit
################################

################################
## Addresses FW: done
function install_fw_addresses
{
clear
cd ../build || exit 1

FWNAME="Addresses"
STR="$FWNAME"
subtitulo

printf "Fetching...\n"
if [ -d Addresses ];then
	cd Addresses
	svn update
else
	svn co svn://svn.savannah.nongnu.org/gap/trunk/system-apps/Addresses
	cd Addresses
fi

clear;subtitulo
ok "${FWNAME}: fetched"

cd Frameworks || exit 1
FWNAME="Addresses"
cd Addresses

_build_FW
sleep ${SLEEP:-2}
}
### End of Addresses
################################


################################
## Addresses and AddressView FW: done
function install_fw_addressview()
{
clear
cd ../build || exit 1

STR="AddressView"
subtitulo

printf "Fetching...\n"
if [ -d Addresses ];then
	cd Addresses
	svn update
else
	svn co svn://svn.savannah.nongnu.org/gap/trunk/system-apps/Addresses
	cd Addresses
fi

cd Frameworks
FWNAME="AddressView"
cd AddressView

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}
}
### End of Addresses
################################

################################
## Pantomime: done
function install_pantomime()
{
clear
cd ../build || exit 1

FWNAME="Pantomime"

STR="$FWNAME"
subtitulo

printf "Fetching...\n"

if [ -d pantomime ];then
	cd pantomime
        svn update
else
	svn co svn://svn.savannah.nongnu.org/gnustep-nonfsf/frameworks/pantomime
	cd pantomime
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}
}
### End of Pantomime
###############################

###############################
## SimpleWebKit: done
function install_SWK()
{
clear
cd ../build || exit 1

FWNAME="SimpleWebKit"

STR="$FWNAME"
subtitulo

printf "Fetching...\n"
if [ -d libs-simplewebkit ];then
	cd libs-simplewebkit
	git pull
else
	git clone https://github.com/gnustep/libs-simplewebkit.git
	cd libs-simplewebkit || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of SWK
###############################



###############################
## HighLighterKit: done
function install_hlkit()
{
clear
cd ../build || exit 1

FWNAME="HighlighterKit"
STR="$FWNAME"
subtitulo

printf "Fetching...\n"
if [ -d HighlighterKit-0.1.3 ];then
	cd HighlighterKit-0.1.3
else
	fetch http://download.savannah.nongnu.org/releases/gnustep-nonfsf/HighlighterKit-0.1.3.tar.gz
	gunzip --force HighlighterKit-0.1.3.tar.gz
	tar -xf HighlighterKit-0.1.3.tar
	cd HighlighterKit-0.1.3 || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of HighLighterKit
###############################

###############################
## Themes for HLKit: done
function install_hkthemes()
{
clear
cd ../build || exit 1

STR="Themes for HLKit"
subtitulo

printf "Fetching...\n"
if [ -d HKThemes ];then
	cd HKThemes
else
	fetch http://download.savannah.nongnu.org/releases/gnustep-nonfsf/HKThemes-1.0.tar.gz
	gunzip --force HKThemes-1.0.tar.gz
	tar -xf HKThemes-1.0.tar
	cd HKThemes || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

printf "Installing..."
if [ ! -d  ${HOME}/GNUstep/Library/HKThemes ];then
        mkdir -p ${HOME}/GNUstep/Library/HKThemes
fi
printf " in ${HOME}/GNUstep/Library/HKThemes...\n"
cp --recursive "Dark.definition" ${HOME}/GNUstep/Library/HKThemes/
cp --recursive "Glow.definition" ${HOME}/GNUstep/Library/HKThemes/

ok "Done"
cd $_PWD
sleep ${SLEEP:-2}

}
### End of Themes for HLKit
###############################

###############################
## Renaissance: done
function install_renaissance()
{
clear
cd ../build || exit 1

FWNAME="Renaissance"
STR="Renaissance"
subtitulo

printf "Fetching...\n"
if [ -d libs-renaissance ];then
	cd libs-renaissance
	git pull
else
	git clone https://github.com/gnustep/libs-renaissance.git
	cd libs-renaissance || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

#export DEBUG=yes
_build_FW
sleep ${SLEEP:-2}

}
### End of Renaissance
##############################


##############################################
### libs-steptalk: done
function install_steptalk
{
clear
FWNAME="StepTalk"
STR="$FWNAME"
subtitulo

cd ../build || exit 1

printf "Fetching...\n"
if [ -d libs-steptalk ];then
	cd libs-steptalk
	git pull
else
	git clone https://github.com/gnustep/libs-steptalk
	cd libs-steptalk || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

STR="Installing StShell";subtitulo

cd ../build || exit 1
cd libs-steptalk
cd Examples/Shell || exit 1
printf "Building...\n"
make &>>$LOG &
PID=$!
spinner
ok "\rDone"

printf "Installing...\n"
sudo -E make install &>>$LOG &
PID=$!
spinner
ok "\rDone"

TOOLS_PATH=$(gnustep-config --variable=GNUSTEP_LOCAL_TOOLS)
if [ -f ${TOOLS_PATH}/stshell ];then
	info "The tool stshell has been found."
else
	alert "The tool stshell was not found."
	exit 1
fi

cd $_PWD
sleep ${SLEEP:-2}

}
### End of StepTalk
###############################################

###############################
## RSSKit: done
function install_rsskit()
{
clear
FWNAME="RSSKit"
STR="$FWNAME"
subtitulo

cd ../build || exit 1

printf "Fetching...\n"
if [ -d RSSKit ];then
	cd RSSKit
	svn update
else
	svn co svn://svn.savannah.nongnu.org/gap/trunk/libs/RSSKit
	cd RSSKit || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of RSSKit
###############################


###############################
## NetClasses: done
function install_netclasses()
{
clear
FWNAME="netclasses"
STR="$FWNAME"
subtitulo

cd ../build || exit 1

printf "Fetching...\n"

if [ -d $FWNAME ];then
	cd $FWNAME
	svn update
else
	svn co svn://svn.savannah.nongnu.org/gap/trunk/libs/$FWNAME
	cd $FWNAME || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of NetClasses
###############################

###############################
### PopplerKit: may be buggy!!! We already have PDFKit
### If so, uncomment DEBUG statement before install

function install_popplerkit
{
clear
FWNAME=PopplerKit
STR="$FWNAME";subtitulo
DIR=popplerkit
HUB=https://salsa.debian.org/gnustep-team/popplerkit.git

### Deps
LIST="poppler" && install_deps

cd ../build || exit 1

printf "Fetching...\n"
if [ -d $DIR ];then
	cd $DIR
	git pull
else
	git clone $HUB
	cd $DIR || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

printf "Patching...\n"
is_quilt
set_quilt
quilt push -a

#export DEBUG=yes
_build_FW
sleep ${SLEEP:-2}

}


##############################
## Performance: done
function install_performance()
{
clear
cd ../build || exit 1

FWNAME="Performance"
STR="Performance"
subtitulo

printf "Fetching...\n"
if [ -d libs-performance ];then
        cd libs-performance
        git pull origin master
else
        git clone https://github.com/gnustep/libs-performance.git
        cd libs-performance || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of Performances
###############################

###############################
## WebServices: done
function install_webservices()
{
clear
cd ../build || exit 1

HUB="https://github.com"
OWNER=gnustep
REPO="libs-webservices"
FWNAME="WebServices"
STR="$FWNAME"
subtitulo

printf "Fetching...\n"
if [ -d ${REPO} ];then
	cd ${REPO}
    git pull
else
	git clone ${HUB}/${OWNER}/${REPO}
	cd ${REPO} || exit 1
fi

clear;subtitulo
ok "${FWNAME}: fetched"

_build_FW
sleep ${SLEEP:-2}

}
### End of WebServices
###############################

###############################
###############################
### Frameworks forked from gs-desktop by Ondrej Florian
###############################
###############################

###############################
### SystemKit; done
###############################

function install_systemkit
{
clear
FWNAME="SystemKit"
STR="$FWNAME";subtitulo

LIST="systemkit" && install_deps

printf "Fetching...\n"
cd RESOURCES/FORKS/FW/${FWNAME} || exit 1
ok "$FWNAME was fetched."

printf "Building...\n"
make clean &>/dev/null
make &>>$LOG &
PID=$!
spinner
ok "\rDone"
printf "Installing...\n"
sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
PID=$!
spinner
ok "\rDone"

check_FW $FWNAME
cd $_PWD
sleep ${SLEEP:-2}
}

###############################
### DesktopKit: done
###############################

function install_desktopkit
{
clear
FWNAME="DesktopKit"
STR="$FWNAME";subtitulo

LIST="desktopkit" && install_deps

printf "Fetching...\n"
cd RESOURCES/FORKS/FW/${FWNAME} || exit 1
ok "$FWNAME was fetched."

printf "Building...\n"
make clean &>/dev/null
make &>>$LOG &
PID=$!
spinner
ok "\rDone"
printf "Installing...\n"
sudo LD_LIBRARY_PATH="$LD_LIBRARY_PATH" PATH="$PATH" -E make messages=yes ${INSTALL_ARGS} install &>>$LOG &
PID=$!
spinner
ok "\rDone"

check_FW $FWNAME
cd $_PWD
sleep ${SLEEP:-2}
}

############################
############################
### Removed from Agnostep
############################
############################

### Empty list: ;-)
