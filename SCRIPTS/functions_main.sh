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
### Functions of Main script: agnowiz.sh
################################

COUNT_CATEGORY=0
COUNT_ITEM=0

### We write header as a HERE DOC
function main_menu_header
{

cat << DYNH > "${MENU}"

function main_menu
{
dialog --backtitle "Agnostep Desktop Wizard" --title "Categories" \\
 --radiolist "Choose a category" 14 70 10 \\
DYNH

}

#############################
function add_category
{
CATEGORY="$1"
if [ -n "${CATEGORY}" ];then
    if [ $COUNT_CATEGORY -gt 0 ];then
        CATEGORY_TAG="off"
    else
        CATEGORY_TAG="on"
    fi
    DESC=$(get_category_info "${CATEGORY}")
    printf ' "%s" "%s" %s'  "${CATEGORY}" "${DESC}" "${CATEGORY_TAG}" >> "${MENU}"
	 
    (( COUNT_CATEGORY++ ))
fi
}

function get_category_info
{
    DESC="unknown"
    if [ -f "${CATEGORY}/MODULE.ini" ] && [ -r "${CATEGORY}/MODULE.ini" ];then
		# shellcheck source=/dev/null
        . "${CATEGORY}/MODULE.ini"
        DESC="$SHORT"
    fi
    echo "$DESC"
}

function main_menu_foot
{
cat << "DYNF" >>"${MENU}"
 2>"$FICHTEMP"
}
DYNF

}

function list_items
{
RET=0
CATEGORY="$1"
if [ -n "$1" ];then
    pushd . >/dev/null
    cd "MODULES/${CATEGORY}" || exit 1
    for ITEM in *
    do
        echo "${ITEM}"
        if get_item_info "${ITEM}"
		then
			continue
		else
			RET=1
			break
		fi
    done
    popd  >/dev/null || exit 1
fi
return ${RET}
}

function get_item_info
{
ITEM="$1"
    if [ -n "$ITEM" ] && [ -f "${ITEM}/INFO.ini" ];then
        unset ITEM_NAME
		 # shellcheck source=/dev/null
        . "${ITEM}/INFO.ini"
		 if [ -z "${ITEM_NAME}" ];then
        		alert "Malformed INFO.ini in ${ITEM}. Aborted."
        		return 1
        fi
        echo -e "${ITEM_NAME}: ${SHORT}\n"
        add_item_submenu "${ITEM_NAME}" "${SHORT}"
    fi
return 0
}

function submenu_header
{
CATEGORY="$1"
cat << DYNH >"${SUBMENU}"
function main_item_menu
{
dialog --backtitle "${CATEGORY}" --title "Items" \\
 --radiolist "Choose an item" 20 70 12 \\
DYNH

}

function add_item_submenu
{
ITEM_NAME="$1"
SHORT="$2"

if [ $COUNT_ITEM -gt 0 ];then
    ITEM_TAG="off"
else
    ITEM_TAG="on"
fi

printf ' "%s" "%s" %s ' "${ITEM_NAME}" "${SHORT}" "${ITEM_TAG}" >> "${SUBMENU}"

(( COUNT_ITEM++ ))
}

function submenu_foot
{

cat << "DYNF" >>"${SUBMENU}"
 2>"$FICHTEMP"
}
DYNF

}

