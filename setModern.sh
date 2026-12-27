#!/bin/bash

####################################################
### AGNoStep Desktop Wizard
### (c) 2026 Patrick Cardona
###
### Thanks for the GNUstep Developers Community.
### This is Free and Open Source software.
### Read License in the root directory.
####################################################

################################
### Set Modern GNUstep system
################################

for SCRIPT in log check_item 
do
	if [ -f SCRIPTS/${SCRIPT}.sh ] && [ -r SCRIPTS/${SCRIPT}.sh ];then
	. SCRIPTS/${SCRIPT}.sh
else
	printf "Scripts were not found. Aborted.\n"
	exit 1
fi
done

clear
STR="Setting Modern GNUstep runtime"
subtitulo

reset_log

### Checking if GNUstep was already installed...

if check_lib "base";then
	alert "Conflict: GNUstep was already installed on this system: you should not reinstall with another runtime. Aborted."
	exit 1
fi

pushd . >/dev/null
cd RESOURCES/MODERN || exit 1
cp -u MODULES.ini ../../
cp -u env_modern.sh ../../SCRIPTS/
ok "GNUstep build was set to provide Modern runtime."
popd > /dev/null || exit 1
