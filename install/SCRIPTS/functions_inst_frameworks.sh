#!/bin/bash

####################################################
### AGNoStep  Desktop
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

####################################
### Installing Frameworks by module
### 			FUNCTIONS
####################################

COUNT_CATEGORY=0
COUNT_LIB=0
MENU=${MENU}
APPMENU=${APPMENU}

function main_menu_header
{
TARGET=$1
cat << DYNH > $MENU
function main_menu
{
dialog --backtitle "Agnostep Wizard" --title "Categories" \\
 --radiolist "Choose a category" 12 70 6 \\
DYNH

}

function add_category
{
CATEGORY="$1"
if [ -n "${CATEGORY}" ];then
    if [ $COUNT_CATEGORY -gt 0 ];then
        CATEGORY_TAG="off"
    else
        CATEGORY_TAG="on"
    fi
    DESC=$(get_category_info ${CATEGORY})
    echo -e "\"${CATEGORY}\" \"${DESC}\" ${CATEGORY_TAG} \\" >>${MENU}
    let COUNT_CATEGORY++
fi
}

function get_category_info
{
    DESC="unknown"
    if [ -f ${CATEGORY}/MODULE.ini ];then
        . ${CATEGORY}/MODULE.ini
        DESC="$SHORT"
    fi
    echo "$DESC"
}

function main_menu_foot
{
cat << "DYNF" >>${MENU}
 2>$FICHTEMP
}
DYNF

}

function list_items
{
CATEGORY="$1"
if [ -n "$1" ];then
    pushd . >/dev/null
    cd MODULES/${CATEGORY} || exit 1
    for ITEM in $(ls)
    do
        echo ${ITEM}
        get_item_info ${ITEM}
    done
    popd  >/dev/null
fi
}

function get_item_info
{
ITEM="$1"
    if [ -n "$ITEM" ] && [ -f ${ITEM}/ITEMINFO.ini ];then
        . ${ITEM}/ITEMINFO.ini
        echo -e "${ITEM}: ${SHORT}\n"
        add_item_menu_item "${ITEMNAME}" "${SHORT}"
    fi
}

function item_menu_header
{
CATEGORY="$1"
cat << DYNH >${ITEMMENU}
function main_item_menu
{
dialog --backtitle "${CATEGORY}" --title "Items" \\
 --radiolist "Choose an Item" 12 70 10 \\
DYNH

}

function add_item_menu_item
{
ITEMNAME="$1"
SHORT="$2"

if [ $COUNT_ITEM -gt 0 ];then
    ITEM_TAG="off"
else
    ITEM_TAG="on"
fi

echo -e "\"${ITEMNAME}\" \"${SHORT}\" ${ITEM_TAG} \\" >>${ITEMMENU}
let COUNT_ITEM++
}

function item_menu_foot
{

cat << "DYNF" >>${ITEMMENU}
 2>$FICHTEMP
}
DYNF

}
