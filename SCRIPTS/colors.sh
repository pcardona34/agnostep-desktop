#!/bin/bash

####################################################
### (c) 2026 - AGNoStep  -  Applications Manager
### Author: Patrick Cardona
###
### Thanks for the GNUstep Developers Community
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Display title and messages
### with colors
################################

COLORS="YES"
if [ -z "$LOG" ];then
	if [ -f SCRIPTS/log.sh ] && [ -r SCRIPTS/log.sh ];then
		. SCRIPTS/log.sh
	else
		"Printf: Log script was  not found. Aborted."
		exit 1
	fi
fi

##########################
### titulo (yellow bold)
### you must set before:
#### STR: the string to show
#### LOG: the log path
function titulo
{
clear
TITLE="=== $STR ==="
yellowb=`tput bold setaf 3`
reset=`tput sgr 0`
echo -e "\n${yellowb} $TITLE ${reset}\n"
echo $TITLE >> $LOG
sleep 2
}

##########################
### subtitulo (bold)
### you must set before:
#### STR: the string to show
#### LOG: the log path
function subtitulo
{
TITLE="*** $STR ***"
bold=`tput bold`
reset=`tput sgr 0`
echo -e "\n${bold} $TITLE ${reset}\n"
echo $TITLE >> $LOG
}

#########################

###########################
### Title (yellow-orange)
### $1: title text
### compatibility with old scripts
function title()
{
STR="$1"
titulo
}

###########################
### SubTitle
### $1: subtitle text
### compatibility with old scripts
function subtitle()
{
STR="$1"
subtitulo
}

##########################
### Alert (red)
### $1: message
function alert()
{
printf "\n \033[22;31m=== Alert! ===\033[0m \n"
printf "\033[22;31m [E] ${1} \033[0m \n\n"
}

##########################
### Warning (magenta)
### $1: message
function warning()
{
printf "\n \033[22;35m=== Warning! ===\033[0m \n"
printf "\033[22;35m /!\ ${1} \033[0m \n\n"
}


##########################
### Info (fg)
### $1: message
function info()
{
printf "\n --- Info --- \n"
printf "(i) ${1} \n\n"
}

##########################
### cli (fg)
### $1: commande
function cli
{
printf "\n\t ${1} \n\n"
}


###########################
### ok (green with point and return)
function ok
{
printf "\033[22;32m${1}\033[0m.\n\n"
}


###########################
### module "enabled"
function enabled
{
printf "Module ${1} is \033[22;32menabled\033[0m.\n"
}

###########################
### just green
function green
{
printf "\033[22;32m${1}\033[0m"
}


#########################
### Test

function testing()
{
STR="My Title"
titulo
	
STR="My subTitle"
subtitulo

info "This is an info."
alert "This is an alert!"
warning "This is a warning!"

printf "This is "; green "good"; printf ".\n"
enabled "test"
ok "Done"

sleep 5
	
### Compat
title "Another title"

subtitle "And its subtitle"
		
}

#############################################
### Uncomment below to test colors functions
# testing


