# AGNoStep Desktop - Core Components

## Classic Flavour Design

### Window Manager

- **Window Manager**: it is a **forked** build of Window Maker (no more debian default package version) to fit better with GNUstep applications. My fork comes from Greg's one (gcasa/gs-wmaker) itself forked from [native Ondrej Florian's work](https://github.com/onflapp/gs-wmaker) for the [GSDE](https://github.com/onflapp/gs-desktop) project.

> [!NOTE]
> Since release 2.0.0, we removed `--static` option to permit again customization. This will continue with the third.

### The Workspace

- In the NeXT/OPENSTEP world, the *Workspace* was the main component: with GNUstep, we use  **GWorkspace** (release 1.2.0 nov. 2026): a GNUstep implementation of the Workspace. It provides a Desktop layer, a FileViewer, a Finder panel, a Recycler.
  - The Desktop layer is not enabled by default and we do not encourage to use it.
- The **Dock**: we use Window Maker own Dock[^1]. We use also its *Clip*.

[^1:] Why not using the Dock provided by GWorkspace itself? Until now, despite many tries,  I was not able to get dynamic appicons contents nor badges with it.

### Session management

> [!IMPORTANT]
> GWorkspace is launched as the main xinit process from the `.xinitrc`/`.xsession` script. 

So when you **logout**:

1. GWorkspace sends a *Terminate* message to all the running GNUstep applications to close them cleanly.
2. Then the X session script wait also for `wmaker` to terminate: see `wait  "$wm_pid"` at the end of `.xsession`/`.xinitrc`. Doing so, we save the state of wmaker.

### Auto-started commands

`autostart` script has been removed.

## Modern Flavour Design

It is available since 3.0.0.

Before building the modern runtime, you will be prompted to install `Grand Central Dispatch`.

### Recommended Window Manager and Workspace Manager

You should use the same as above for a daily use.
You could also try several alternatives...

### Alternative Window Manager

- **pkgdemon/gnustep-windowwmanager** by Joseph Maloney (forked from **Gershwin** project, itself forked from **uroswm**):  it does not yet work with Legacy[^2], but builds with modern runtime.

[^2:] Porting to Legacy would be a huge work, because you need to inspect and replace each @property and set/get methods.

> [!WARNING]
> I found some issue with Panels missing their titlebar, like within GNUMail after a time elapsed.

### Alternative Workspace Manager

- **Finder** (real appname is `FileViewer.app`) by Greg Casamento could be set as an alternative to GWorkspace. It is a work in progress. If you come from the MacOS world, give it a try.

### Alternative Dock

- **WMDock** by Greg Casamento could be set as an aternative to wmaker dock.


## Other Core GNUstep Applications

Both Classic and Modern Desktops have:

- Recycler: to manage the Trash folder.
- SystemPreferences: to set the defaults...
- Terminal: an XTerm alternative

## More apps?

Of course, you can add more apps with [Agnostep Apps Manager](../../../../agnostep-apps-manager) later.

## Wallpaper management

- With release 3.0.0, the wallpaper (background) will be handled by [agnostep-wall](../../../../agnostep-wall) module.

> [!WARNING]
> It seems not working with gnustep-windowwmanager:feature not yest implemented.

### Under the ground

This section provides more technical infos.
 
- **Notifyer**: [dunst](https://dunst-project.org/) is just used at launching time. With GNUstep Applications like Updater or Birthday, we will use badges instead.
- [DBusKit](https://github.com/gnustep/libs-dbuskit) provides also Desktop Notification from SimpleAgenda. But it may fail to build with Legacy runtime.
- **Compositing**: until now, picom has been removed. We do not use any since release 2.0.0.
- **System Infos**: [conky](https://github.com/brndnmtthws/conky) panel has been removed in favour of native in purpose GNUstep apps with dynamic appicons content.
- Weather data is fetched from [Wttr.in API](https://github.com/chubin/wttr.in). Used by Meteo.app. 
- [GNUstep](https://github.com/gnustep/): latest built from sources with **GNU Runtime** within Classic or with **libobjc2** within Modern Flavour. 
- All the apps are built from sources (git, svn...) and so benefit from the latest official patches or commits.
- AGNOSTEP in purpose Theme: mostly inspired by Papirus Icon theme and GNUstep Sleek Theme: provided by the separate [agnostep-theme](../../../../agnoste-theme) module.
- Session Display Manager: [Lightdm](https://github.com/canonical/lightdm) is a fallback until we make loginpanel.app fully working: it is a work in progress.
- Sound is handled by [Alsa](https://www.alsa-project.org/wiki/Main_Page) (not pulse-audio) and a compliant Audio Mixer: Mixer.app (forked from VolumeControl) on RPI.
- RPI tools: only on RPI when the hardware is detected, if not substituted: cf. how to set default printer within CUPS in the Printer Help.
- Password Manager: [pass](https://www.passwordstore.org/) has a GNUstep interface since release 2.0.0. Will be updated asap by a new full gui native app.
- Installation scripts: they use [Bash](https://manpages.debian.org/trixie/bash/bash.1.en.html) and [Dialog](https://manpages.debian.org/stretch/dialog/dialog.1.en.html)

