# AGNoStep Desktop - INSTALL

## I. Prerequisites

### A- Computer wired to the Internet

- OS updates, dependencies and also Agnostep modules need all to fetch content from the Internet.

### B- Debian Lite OS expected

1) Install a fresh minimal Debian Trixie (13.x): you can download the minimal installation image from the [Debian website](https://www.debian.org/distrib/netinst) and create a bootable USB drive.

> [!NOTE]
> Until now, the whole Agnostep project has been developped and tested on a **Debian Trixie OS** (13.x). It could not work on BSD, or another GNU/Linux family, like Redhat or Fedora, until you adjust all the dependencies. If you do so, let me know: pull requests are welcome.

> [!TIP]
> **On a Raspberry Pi**, use instead `RPI Imager` to copy the Raspberry Pi 64-Bit Lite OS image on your SD card.

2) Boot with your USB key or SD-card:
  - With the RPI flavour, the Debian Lite System will be readt to use. Follow on B stage.
  - With a standard Debian Lite image, follow the installation instructions to setup the system. 

### C- Privileges

- Your User account must belongs to the group 'sudo: you must have root privileges:

```console
	sudo -v
```

Otherwise, namely on Debian Lite, install `sudo`, then add the current user (by example'patrick' below) to the 'sudo' group:

```console
   su
   apt install sudo
   /usr/sbin/usermod -aG sudo patrick
   exit
   exit
```

> [!NOTE]
> On Debian for the Raspberry Pi, it has been already done.

### D- Git

- You must install git to fetch this repo.

```console
	sudo apt install git
```

### E- Coding folder

- Create a 'SOURCES' directory in you home folder to build all is needed:

```console
	cd
	mkdir SOURCES && cd SOURCES
```

### F - Fetch agnostep-desktop repo

- Clone this repository:

```console
	git clone https://github.com/pcardona34/agnostep-desktop
	cd agnostep-desktop
```

## II. Run the wizard

> [!CAUTION]
> NEVER install any related GNUstep lib or app from any Debian or any Redhat package: this would conflict with the GNUstep System built by AGNoStep and break your System. To install the Desktop, use ever AGNoStep Wizard like below.

```console
bash ./agnowiz.sh
```

> [!NOTE]
> By default, the Wizard will set and install the **GNUstep Legacy runtime**.
> If you would like the Modern one (with **libobjc2**), you must customize the installation before you run the wizard: read [MODERN Howto](Documentation/MODERN.md); make the changes and then come back here.

Then, from the main menu, follow all the stages from 1 to 6... See [B- The installation stages detailed](b-the-installation-stages-detailed).

Then try it with:

```console
	cd && startx
```

If all is right and expected:
- Logout the desktop and run again `Agnostep Wizard`.
- From the main menu, choose stage 7 to install a display manager (graphical login).

> [!TIP]
> Once the Display Manager has been set, if you need to use CLI again, use TTY2 to log into the console: `CTRL-ALT-F2`.  
> Then go back to the graphical environment with: `CTRL-ALT-F7` (from a graphical session startd with `lightDM`) or `CTRL-ALT-F3` (from a graphical session startd with `loginpanel.app`).

## III - Localization

> [!NOTE]
> Until now, most of the installation scripts are only in English.
> But the installer script will let you choose the most accurate locale.

- Localization within installed AGNoStep Desktop depends of the state of the respective translations of the apps in the GNUstep project. We tried to provide French localization for most applications.

## IV - Misc

### A- About updating

#### Can I update from a previous release of Agnostep Desktop?

NO. As Agnostep design was completely changed, you may not update from the first or the second release. You must start from a fresh install.

#### How the 3rd release will update itself

Thanks to the new design, each module is updated each time the Wizard runs. So you have ever the latest.

### B- The installation stages detailed

Each stage is using a module: follow each link to read details and related items.

- [1_agnostep-init](../../../../1_agnostep-init): prepare the installation.
- [2_gnustep-system-legacy](../../../../2_gnustep-system-legacy):  install tools and make, then GNUstep libs and Legacy runtime; or [2_gnustep-system-modern](../../../../): install GCD, libobjc2, then GNUstep libs and Modern runtime,  with ARC and Blocks enabled.
- [3_agnostep-windowmanager](../../../../3_agnostep-windowmanager): install a windowmanager.
- [4_gnustep-frameworks](../../../../4_gnustep-frameworks): install all needed GNUstep frameworks.
- [5_gnustep-core-apps](../../../../5_gnustep-core-apps): install core applications.
- [6_agnostep-settings](../../../../6_agnostep-settings): set user settings.
- [7_agnostep-login](../../../../7_agnostep-login): install a graphical login (display manager).

### C- Quick Run

- What could be a *Quick Run*? It would be a way to automate all the user's choices and execute the whole installation process from  stages 1 to 7.
- This feature should be provided soon. Not yet.
