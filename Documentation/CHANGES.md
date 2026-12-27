# CHANGES: AGNoStep Desktop

## Changes of the Release Beta 3.0.0 (work in progress)

### New Wizard Design

- Following the New Agnostep General Design, the new **Agnostep Desktop Wizard** is using **dynamic menus** with enabled modules (see `MODULES.ini`). Each **Agnostep module** is provided by a *git submodule*. In each module, you have **items** following the **AUPI specification** as described in the main Agnostep project.

### New Modern runtime provided

- This 3rd release provides an **alternative Toolchain** to build a **modern GNustep runtime** with namely: Apple Grand Central Dispatch, GNUstep **libobjc2**  
compiled with **Clang**.

- The relevant modern Desktop provides **optional alternative components** too:
  - **gnustep-windowmanager** (forked from Joe's Maloney) as an alternative to   
wmaker.
  - **apps-dock** (by Greg Casamento) as a modern Dock.
  - **Finder (FileViewer)** : as an alternative to GWorkspace.

Of course, if you do not want these modern features yet, you can   
still install the Classic desktop: see below.

### Classic (Legacy) is still there

- Of course, agnostep-desktop still provides a **Classic** Desktop with  
stability and daily use in mind with NeXTSyle like menus and GNUstep Legacy runtime built with GNU GCC compiler. It uses both Window Maker (but a forked build now) and  
GWorkspace (latest build too: 1.2.0) 

### Simplified Core Apps List

- **Core Apps list** was reduced to improve testing of the Desktop  
installation: i.e. SystemPreferences, GWorkspace and Terminal.

### New Frameworks

Two frameworks were added from GSDE project:

- **SystemKit**
- **DesktopKit**

> [!WARNING]
> Not building yet with Legacy... Work in progress.

### New Graphic Login

- On stage 7th, a new Login Panel (fork of loginpanel.app) will be provided as an alternative to lightdm: work in progress.

### Theming 

Theming was removed from agnostep-desktop and ported to a separate module.

- See [agnostep-theme](../../../../agnostep-theme)

### Wallpapers

Wallpapers collection management was also removed and ported to a separate module.

- See [agnostep-wall](../../../../agnostep-wall)

### Applications management

AgnostepManager was removed and ported to its own repository:

- See new [agnostep-apps-manager](../../../../agnostep-apps-manager)
- It will provide an enhanced apps catalog too and follow the new General Agnostep Design.
- As it could work on other GNUstep desktop projects, it aims to become an universal GNUstep applications installer basis...

### Improved Bash Scripts

- Fixed an issue within `misc_info.sh`: path of `INFOS` folder  
 was broken since `Agnostep-theme` was included in the core  
Agnostep project.
- All installation scripts revised and improved.
- Most of them rewritten to fit with the new design of the Wizard.
 
### Misc

- New CLI logo for all Agnostep tools and modules.
