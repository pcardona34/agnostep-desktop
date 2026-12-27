#!/bin/bash

####################################################
### AGNoStep  Desktop  Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Main script: agnoswiz.sh
################################

### VARS
################################
FICHTEMP=$(mktemp /tmp/agno-XXXXX)
trap 'rm -f $FICHTEMP' EXIT
MENU=$(mktemp /tmp/agno-XXXXX)
trap 'rm -f $MENU' EXIT
SUBMENU=$(mktemp /tmp/agno-XXXXX)
trap 'rm -f $SUBMENU' EXIT

# Sourcing AGNOSTEP and MODULES init
INIS="AGNOSTEP MODULES"
for INI in $INIS
do
    if [ -f "${INI}.ini" ] && [ -r "${INI}.ini" ];then
        # shellcheck source=/dev/null
        . ./"${INI}.ini"
    else
        printf "ERROR: %s.ini was not initialized.\n" "${INI}"
        exit 1
    fi
done

### Include functions
################################

FUNCS="log colors stop spinner fetcher functions_prep functions_remove_item std_build check_item patch_with_quilt functions_main"

for FUNC in $FUNCS
do
    if [ -f "SCRIPTS/${FUNC}.sh" ] && [ -r "SCRIPTS/${FUNC}.sh" ];then
        # shellcheck source=/dev/null
        . ./"SCRIPTS/${FUNC}.sh"
    else
        printf "ERROR: Functions from SCRIPTS/%s.sh could not be imported.\n" "${FUNC}"
        exit 1
    fi
done

### Debuging level
###############################
DEBUG=${DEBUG:-NO}
if [ "${DEBUG}" == "YES" ];then
    export STOP=1
else
    export STOP=0
fi

################################
### Splash screen

if [ -f SCRIPTS/splash.sh ] && [ -r SCRIPTS/splash.sh ];then
     # shellcheck source=/dev/null
    . SCRIPTS/splash.sh
else
    warning "Splash screen could not be imported."
fi

################################
### Main part
export STR="Agnostep Desktop Wizard is starting..."
titulo

### Logging
################################
reset_log
stop
################################
### Check env and system
if [ -z "${SANITY}" ];then
	sanity_check || exit 1
	stop
else
	if [ "$SANITY" == "YES" ];then
		ok "Your context is ok: you are welcome"
		sleep 1
	fi
fi

################################
### Modern env?
if [ -f SCRIPTS/env_modern.sh ] && [ -r SCRIPTS/env_modern.sh ];then
	. SCRIPTS/env_modern.sh
fi

################################
### Building dynamic menu
main_menu_header

### Updating modules
STR="Updating Modules"
subtitulo

git submodule update --remote
ok "Done"
sleep 2
stop

### Listing enabled modules
pushd . >/dev/null
cd MODULES || exit 1
for MOD in *
do
    STATUS=$(grep "${MOD}" ../MODULES.ini | awk -F= '{print $2}')
    if [ "$STATUS" == "YES" ];then
        enabled "${MOD}"
        add_category "${MOD}"
    else
        echo -e "Module ${MOD} is disabled.\n"
    fi
done
sleep 0.5
popd >/dev/null || exit 1
main_menu_foot

stop

# shellcheck source=/dev/null
. "$MENU" || exit 1
if main_menu; then
    REP=$(cat "$FICHTEMP")
    echo "You chose $REP"
    submenu_header "$REP"

    if list_items "$REP";then
    	submenu_foot
    	# shellcheck source=/dev/null
    	. "$SUBMENU" || exit 1
    	if main_item_menu;then
        	ITEM=$(cat "$FICHTEMP")
        	echo "You chose $ITEM"
        	pushd . >/dev/null
        	cd MODULES/"${REP}"/"${ITEM}" || exit 1
        
        	if [ -f INFO.ini ] && [ -r INFO.ini ];then
        		# We do not want a ghost item name
				unset ITEM_NAME
        		# shellcheck source=/dev/null
        		. INFO.ini
        		if [ -z "${ITEM_NAME}" ];then
        			alert "Malformed INFO.ini in ${ITEM}. Aborted."
        			exit 1
        		fi
        	else
        		alert "Could not read INFO.ini."
        		exit 1
        	fi
        
        	dialog --backtitle "${ITEM_NAME}" --title "About" --msgbox \
           "${LONG}" 12 60
        	if dialog --backtitle "${ITEM_NAME}" --title "Installation" \
            --yesno "Do you confirm the installation of ${ITEM_NAME}?" 12 60
        	then
            	if [ "${ITEM_NAME:0:8}" == "Template" ];then
                  alert "This is not a true ITEM. Abandon."
                	exit 1
            	fi
           if [ "${ITEM_NAME}" == "ALL" ];then
                info "This is a special case: all the items will be installed \
                for that category..."
                sleep 3
                cd ..
                for ITEM in *
                do
                	if [ -d "${ITEM}" ];then
                		case "${ITEM}" in
                			"Template") continue;;
                			"ALL") continue;;
                			*) echo "$ITEM"
                			pushd . >/dev/null
                			cd "${ITEM}" || exit 1
							if [ -f INFO.ini ] && [ -r INFO.ini ];then
								# We do not want a ghost item name
								unset ITEM_NAME
        						# shellcheck source=/dev/null
        						. INFO.ini
        						if [ -z "$INFO_ITEM" ];then
        							alert "Malformed INFO.ini in ${ITEM}. Aborting"
        							exit 1
        						fi
        					else
        						alert "Could not read INFO.ini."
        						exit 1
        					fi
                           ### Dependencies
                            if [ -n "$GSNEED" ];then
	                            check_gsneed || exit 1
                            fi

                            if [ -n "${DEBS}" ];then
	                            install_debs "${DEBS}" || exit 1
                            fi
                            sleep 2;clear
							### End of Dependencies
                            echo "Installation will start soon..."
            				pushd . >/dev/null
            				if [ ! -d build ];then
                				mkdir build && cd build || exit 1
            				else
                				cd build || exit 1
            				fi
            				printf "Fetching...\n"
            				case "$FETCHER" in
                				"git") clone;;
                				"svn") getSubversion;;
                				"fetch") fetch "$URL";;
            				esac
            				ok "Done"
            				popd >/dev/null || exit 1
            				if [ -f install.sh ] && [ -r install.sh ];then
                			# shellcheck source=/dev/null
                        	. ./install.sh
                				popd >/dev/null || exit 1
            				else
                				alert "No builtin install Script."
                				exit 1
            				fi;;
                		esac
                	fi
                done
                exit 0
            fi
            ########################### Case of one item to install
            ### Dependencies
            
            if [ "$ITEM_NAME" == "c_Optional_IntelMacBookSet" ];then
            	if ! is_hw_apple;then
            			alert "Not an Apple hardware."
            			exit 1
            	fi
            fi
            
            if [ "$ITEM_NAME" == "a_Prepare" ];then
            	debian_update || exit 1
            fi
            
            if [ -n "${DEBS}" ];then
	            install_debs "${DEBS}" || exit 1
            fi
            
            if [ -n "$GSNEED" ];then
	        	check_gsneed || exit 1
            fi
            
            sleep 3;clear
			### End of Dependencies
            echo "Installation will start soon..."
            pushd . >/dev/null
            if [ ! -d build ];then
                mkdir build && cd build || exit 1
            else
                cd build || exit 1
            fi
            printf "Fetching...\n"
            case "$FETCHER" in
                "git") clone;;
                "svn") getSubversion;;
                "fetch")
                	if [ ! -f "${REPO}.tar.gz" ];then
                		fetch "$URL"
                	else
                		echo -e "Already fetched.\n"
                	fi;;
                "none") echo -e "Already provided.\n";;
            esac
            ok "Done"
            popd >/dev/null || exit 1

            if [ -f install.sh ];then
                # shellcheck source=/dev/null
                . ./install.sh
            else
                alert "No builtin install Script."
                exit 1
            fi
            popd >/dev/null || exit 1

        else
            info "Installation aborted by User."
        fi
    fi
  fi
fi
