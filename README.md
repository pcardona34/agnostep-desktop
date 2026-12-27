# agnostep-desktop

> [!NOTE]
> Agnostep Wizard is complete and complies with the new AGNoStep design by modules. You can test it now.

This is the core component of [AGNoStep](../../../agnostep) project: its Desktop. It is provided under the [MIT License](LICENSE).

To understand the whole project and how the components work together, read [AGNoStep Main Documentation](../../../agnostep/blob/main/Documentation), mainly its [Overwiew](../../../agnostep/blob/main/Documentation/OVERVIEW.md).

- Read [RELEASE](Documentation/RELEASE.md) to know the current status.
- See [CHANGES](Documentation/CHANGES.md) to read the details of the latest changes.

## Screenshots

AGNostep-desktop Classic with defaults GNUstep theme. This Third Release is minimalist.

![AGNoStep-Desktop](Screenshots/Agnostep_3_Classic.png)

AGNostep-desktop classic **customized** with a theme (see [agnostep-theme](../../../agnostep-theme)) and a background (see [agnostep-wall](../../../agnostep-wall)) and several apps installed with [agnostep-apps-manager](../../../agnostep-apps-manager).

![AGNoStep-Desktop-Customized](Screenshots/Agnostep_3_Customized.png)

## Components

This Third release provides a choice between _Classic_ (still recommended) and _Modern_  (more experimental) Desktops.

### Classic Desktop

The Classic Desktop is **enabled by default** and it provides the **Legacy** GNUstep runtime built from latest commits (git clone) with the GNU Compiler: **GCC**. Read [Core Desktop](Documentation/CORE_DESKTOP.md) to get more info.

### Modern Desktop

This Modern Core Desktop is **disabled by default**. Read below [How to install](##how-to-install) to change this setting. 

It provides the **Modern** GNUstep runtime (**libobjc2**) built from latest commits (git clone) with the **Clang** compiler. Read [Core Desktop](Documentation/CORE_DESKTOP.md) to get more info.

> [!CAUTION]
> When you choose a GNUstep runtime, Legacy or Modern, you cannot then switch to the other. Mixing the both is not recommended. So if you change your mind, you will need to reinstall all the stuff: libs, frameworks and applications too on a new fresh system.

## How to install

- Read [INSTALL](Documentation/INSTALL.md).

## How to add more apps

- Install and use then [agnostep-apps-manager](../../../agnostep-apps-manager).
