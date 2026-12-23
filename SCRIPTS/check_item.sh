#!/bin/bash

####################################################
### AGNoStep Desktop Wizard and Agnostep Apps Manager
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

if [ -z "$COLORS" ];then
    if [ -f SCRIPTS/colors.sh ] && [ -r SCRIPTS/colors.sh ];then
        # shellcheck source=/dev/null
        . SCRIPTS/colors.sh
    fi
fi
if [ -z "$FIND" ];then
    if [ -f SCRIPTS/find_app.sh ] && [ -r SCRIPTS/find_app.sh ];then
        # shellcheck source=/dev/null
        . SCRIPTS/find_app.sh
    fi
fi

#########################################
### Check if the app is ok
### $1: the name of the installed App.
#########################################
function check
{
APP="$1"
if [ -z "$APP" ];then
	alert "The APP name is empty."
	printf "Use:"
	cli "$0 <APP_NAME>"
	return 1
fi

APPS=$(gnustep-config --variable=GNUSTEP_LOCAL_APPS)
ISSUES="https://github.com/pcardona34/agnostep-desktop/issues"

if ! [ -d "${APPS}" ];then
	alert "Applications Folder was not found!"
	return 1
fi

CHEMAPP=""
pushd . >/dev/null
if findapp "${APP}" && [ -n "$CHEMAPP" ];then
	ok "The application ${APP} has been found"
else
	alert "ERROR! The application ${APP} was not found in ${INSTALL_DIR}.\nPlease, report this issue at:\n${ISSUES}"
	return 1
fi
popd >/dev/null || exit 1
}

#########################################
### Check if the Framework is ok
### $1: the name of the FW.
#########################################

function check_framework
{
### VARS ENV
FW="$1"
if [ -z "${FW}" ];then
	alert "The Framework name is empty."
	printf "Use:"
	cli "$0 <FW_NAME>"
	return 1
fi

LIB=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARY)
ISSUES=https://github.com/pcardona34/agnostep-desktop/issues

if ! [ -d "${LIB}/Frameworks" ];then
	alert "Error: the Frameworks Folder was not found.\n"
	return 1
fi

if [ -d "${LIB}/Frameworks/${FW}.framework" ];then
	ok "The Framework ${FW} has been found."
else
	alert "The Framework ${FW} was not found.\nPlease, report this issue at:\n${ISSUES}"
	return 1
fi
}

#########################################
### Check if the Lib is ok
### $1: the name of the lib.
#########################################

function check_lib
{
### VARS ENV
LIB="$1"
if [ -z "${LIB}" ];then
	alert "The library name is empty."
	printf "Use:"
	cli "$0 <LIB_NAME>"
	return 1
fi

LIBS=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARIES)
ISSUES=https://github.com/pcardona34/agnostep-desktop/issues

if ! [ -d "${LIBS}" ];then
	alert "Error: Libraries Folder was not found."
	return 1
fi

if [ -f "${LIBS}/lib${LIB}.so" ];then
	ok "The Library ${LIB} has been found."
elif [ -f "${LIBS}/libgnustep-${LIB}.so" ];then
	ok "The GNUstep Library ${LIB} has been found."
else
	alert "The Library ${LIB} was not found.\nPlease, report this issue at:\n${ISSUES}"
	return 1
fi
}

#############################################
### GNUstep lib, framework or app is needed

function check_gsneed
{
for NEED in ${GSNEED}
do
	printf "Checking %s...\n" "${NEED}"
	case "$NEED" in
			"MAKEFILES")
                check_makefiles || exit 1;;
			"BASE")
				check_lib "base" || exit 1;;
			"GUI")
				check_lib "gui" || exit 1;;
			"BACK")
				check_back || exit 1;;
			"PDFKIT")
				check_framework "PDFKit" || exit 1;;
			"SYSTEMPREFERENCES")
				check "SystemPreferences" || exit 1;;
			"RENAISSANCE")
				check_lib "Renaissance" || exit 1
				check "GSMarkupBrowser" || exit 1;;
			"HIGHLIGHTERKIT")
				check_lib "HighlighterKit" || exit 1;;
			"ADDRESSES")
				check_lib "Addresses" || exit 1
				check_lib "AddressView" || exit 1;;
			"RSSKIT")
				check_lib "RSSKit" || exit 1;;
			"PERFORMANCE")
				check_lib "Performance" || exit 1;;
			"WEBSERVICES")
				check_lib "WebServices" || exit 1;;
			"NETCLASSES")
				check_lib "NetClasses" || exit 1;;
			"ICONMANAGER")
                check "IMPreferences" || exit 1;;
            *)
                alert "Unknown case: check function 'check_gsneed'..."
			    exit 1;;
	esac
done
}

#############################################
### Check MAKEFILES
function check_makefiles
{
NEEDED=$(gnustep-config --variable=GNUSTEP_MAKEFILES)

if [ -f "${NEEDED}/GNUstep.sh" ];then
    ok "Makefiles were found."
    sleep 1
	return 0
else
    alert "Tools-make must be installed."
    sleep 4
    return 1
fi
}

#############################################
### Check GNUstep BACK
function check_back
{
GSLIB=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARY)

result=$(find "${GSLIB}" -iname '*gnustep*back*' -print -quit)
status=$?

if [ $status -eq 0 ] && [ -n "$result" ];then
   ok "GNUstep libs-back was found.";sleep 2
	return 0
else
   alert "GNUstep libs-back must be installed."
   sleep 4
	return 1
fi
}

#########################################
### Check if the THEME is ok
### $1: the name of the installed THEME.
#########################################

function check_USER_THEME
{
### VARS ENV
THEME="$1"
if [ -z "$THEME" ];then
	alert "The THEME name is empty."
	printf "Use:"
	cli "$0 <THEME_NAME>"
	return 1
fi
ULIB=$(gnustep-config --variable=GNUSTEP_USER_LIBRARY)
GNUSTEP_THEMES_DIR=${ULIB}/Themes

if ! [ -d "$GNUSTEP_THEMES_DIR" ];then
	sudo mkdir -p "$GNUSTEP_THEMES_DIR"
fi

pushd . >/dev/null
cd "$GNUSTEP_THEMES_DIR" || return 1
if [ -d "${THEME}" ] || [ -d "${THEME}.theme" ];then
	info "The Theme ${THEME} has been found: ok."
else
    return 1
fi
popd >/dev/null || exit 1
}

function check_GLOBAL_THEME
{
### VARS ENV
THEME="$1"
if [ -z "$THEME" ];then
	alert "The THEME name is empty."
	printf "Use:"
	cli "$0 <THEME_NAME>"
	return 1
fi
LIB=$(gnustep-config --variable=GNUSTEP_LOCAL_LIBRARY)
GNUSTEP_THEMES_DIR="${LIB}/Themes"

pushd . >/dev/null
cd "$GNUSTEP_THEMES_DIR" || return 1
if [ -d "${THEME}" ] || [ -d "${THEME}.theme" ];then
	info "The Theme ${THEME} has been found: ok."
    popd >/dev/null || exit 1
else
    popd >/dev/null || exit 1
    return 1
fi
return 0
}

function check_THEME
{
export THEME="$1"
ISSUES="https://github.com/pcardona34/agnostep-desktop/issues"

if check_GLOBAL_THEME "${THEME}" || check_USER_THEME "${THEME}";then
	echo "All is ok for theme ${THEME}."
    return 0
else
    alert "The theme ${THEME} was not found. \nReport the issue at \n${ISSUES}"
    return 1
fi
}
