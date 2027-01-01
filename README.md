<div align="center">

# 🎩 Opulentissima

## *An Arch Linux BSPWM Desktop, Dressed for Four Seasons*

Four themes. One X11 desktop. A collection of dotfiles and scripts that make the whole estate change its clothes at once.

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-supported-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![BSPWM](https://img.shields.io/badge/Window%20Manager-bspwm-2E3440?style=for-the-badge)
![X11](https://img.shields.io/badge/Display%20Server-X11-5B8C5A?style=for-the-badge)
![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)

*A carefully arranged desktop for people who believe even a window manager ought to have some manners.*

</div>

---

## What Is Opulentissima?

Opulentissima is an Arch Linux dotfiles and desktop-configuration project built around **bspwm on X11**. It brings together a window manager, keyboard shortcuts, terminal and application settings, shell configuration, launchers, notifications, wallpapers, and themed appearance files.

The project includes four coordinated themes. The theme switcher updates the relevant configuration links and appearance settings for bspwm, Kitty, Rofi, jgmenu, Dunst, qutebrowser, GTK, the cursor, icons, Neovim, and the wallpaper.

It is intended for users who want a ready-to-customise desktop rather than a general-purpose installer for every Linux distribution.

## Themes

| Theme | Character | Icon theme | Cursor theme |
| --- | --- | --- | --- |
| **Apricity** | Warm, muted tones | Gruvbox-Plus-Dark | apricity |
| **Viridescent** | Deep greens | viridescent-i | viridescent |
| **Everblush** | Soft green and dark tones | BeautyLine | everblush |
| **Rubescent** | Crimson accents | rubescent-i | rubescent |

Switch themes from the Rofi picker:

~~~bash
~/.config/themes/picker.sh
~~~

Or select one directly:

~~~bash
~/.config/themes/switch.sh apricity
~~~

Replace **apricity** with **viridescent**, **everblush**, or **rubescent**.

## Desktop Components

| Area | Components |
| --- | --- |
| Window management | bspwm, sxhkd |
| Compositor and desktop settings | picom, xsettingsd |
| Application launchers and menus | Rofi, jgmenu |
| Notifications | Dunst |
| Terminals | Kitty, Ghostty |
| Browser and editor | qutebrowser, Neovim |
| Shell and prompt | Bash, Starship, zoxide, McFly, Carapace, pay-respects, thefuck |
| File management | Thunar, udiskie, file-roller |
| Media and images | mpv, pavucontrol, nsxiv |
| Clipboard and screenshots | clipcat, xclip, xsel, maim |
| Wallpaper | Nitrogen and a custom wallpaper picker |
| Appearance | GTK settings, icon themes, cursor themes, fonts, and theme-specific wallpapers |

The repository also contains a BlackArch application-menu script. The package-install mode can enable the BlackArch repository, but **it does not install every package in the BlackArch collection**.

## Screenshots

| Theme picker | Wallpaper picker |
| --- | --- |
| ![Theme picker](asset/theme-widget.png) | ![Wallpaper picker](asset/walpapper-widget.png) |

**Rofi — Rubescent**

<div align="center">

![Rofi Rubescent](asset/rofi-rubescent.png)

</div>

**BlackArch application menu**

<div align="center">

![BlackArch menu](asset/blackarch-menu.png)

</div>

## Repository Structure

| Path | Purpose |
| --- | --- |
| **Config/** | Application and desktop configuration files copied into **~/.config/**. |
| **Home/** | User-level dotfiles, such as Bash and X11 session configuration. |
| **Local/share/** | Local user assets, including icon themes, copied into **~/.local/share/**. |
| **asset/** | Screenshots used in this README. |
| **install.sh** | Installer for package setup and/or dotfile deployment. |
| **packages.txt, repo.txt, aur.txt** | Package inventory/reference lists. The installer currently defines its package arrays directly in **install.sh**. |

## Installation

### Requirements

- Arch Linux.
- An internet connection.
- A user account with working sudo access.
- An X11-capable system.

Clone the repository:

~~~bash
git clone https://github.com/thenonesuch/Opulentissima.git
cd Opulentissima
~~~

### Install packages and deploy the configuration

Run the installer with the **--packages** option and choose a theme:

~~~bash
./install.sh --packages rubescent
~~~

The installer performs these tasks:

1. Requests sudo access.
2. Adds the Chaotic-AUR and BlackArch repositories if they are not already configured.
3. Installs **paru** and **yay**.
4. Asks which graphics hardware is present: NVIDIA 580xx, Intel, and/or AMD. Multiple choices can be entered as comma-separated values, such as **1,2**.
5. Installs the selected graphics packages and, for NVIDIA DKMS, checks for matching kernel headers.
6. Installs the package arrays defined in **install.sh**.
7. Backs up existing **~/.config** entries corresponding to the repository's **Config/** directories.
8. Copies the configuration files, local assets, and selected home dotfiles.
9. Creates the qutebrowser configuration symlink and applies the selected theme.
10. Requests anime wallpapers from Wallhaven's monthly toplist, using pages 1–21 and a minimum resolution of 1920×1080. Existing files in **~/Pictures/Wallpapers** are skipped.

The actual wallpaper count depends on the results returned by Wallhaven and successful downloads; the script does not guarantee an exact total.

### Deploy configuration without package installation

To copy the configuration and apply a theme without running the package/repository setup:

~~~bash
./install.sh everblush
~~~

This mode still performs the configuration deployment and wallpaper-fetching steps.

### Change the theme later

Use the picker:

~~~bash
~/.config/themes/picker.sh
~~~

Or call the switcher directly:

~~~bash
~/.config/themes/switch.sh viridescent
~~~

Available names: **apricity**, **viridescent**, **everblush**, and **rubescent**.

## Important Notes

- **Arch Linux only:** the installer uses pacman, paru, and Arch-specific repository configuration. Other distributions are not supported by the current script.
- **Review before running:** package mode changes **/etc/pacman.conf**, installs system packages, and may install graphics drivers. Read **install.sh** before executing it.
- **Backup scope:** the installer backs up matching existing entries under **~/.config**. It does not create a complete backup of your home directory or **~/.local/share**. The **.bashrc**, **.bash_profile**, **.xinitrc**, and **.Xresources** files are copied to your home directory; an existing **.gitconfig** is left untouched.
- **Package retry behaviour:** failed package operations are retried indefinitely, with a pacman database refresh between attempts. Stop the installer with **Ctrl+C** if the underlying issue needs manual attention.
- **Repository manifests:** **packages.txt**, **repo.txt**, and **aur.txt** are present as reference lists. The active package arrays are currently maintained inside **install.sh**; the lists are not loaded by that script.

## FAQ

**Does it work on distributions other than Arch Linux?**

Not with the current installer. It relies on Arch-specific package and repository tools.

**Does enabling BlackArch install its entire tool collection?**

No. The installer configures the BlackArch repository. It installs only the packages explicitly requested by its own package arrays and hardware selection.

**Can I change the theme without reinstalling packages?**

Yes. Use the theme picker or call **switch.sh** with one of the four theme names.

**Why does package installation keep retrying?**

The installer is written to retry failed package commands indefinitely. Check the network, repository configuration, mirrors, and the failing package; then interrupt the script if necessary.

## License

See [LICENSE](LICENSE) for the project's license.

<div align="center">

**[thenonesuch](https://github.com/thenonesuch)**

*Opulentissima — a desktop arranged with a certain degree of ceremony.*

</div>
