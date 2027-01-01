

<div align="center">

# 🎩 Opulentissima

### *A Most Distinguished Arch Linux Desktop*

*Four Seasons. One Desktop. An Unreasonable Devotion to Elegance.*

![Arch Linux](https://img.shields.io/badge/Arch%20Linux-supported-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![BSPWM](https://img.shields.io/badge/Window%20Manager-bspwm-2E3440?style=for-the-badge)
![X11](https://img.shields.io/badge/Display%20Server-X11-5B8C5A?style=for-the-badge)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)

*For the discerning gentleman who believes that even a desktop ought to possess impeccable manners.*

</div>

---

## 🕯️ The Estate

**Opulentissima** is a bespoke Arch Linux desktop configuration, built upon **bspwm and X11**.

A carefully assembled collection of applications, scripts, and dotfiles, accompanied by four coordinated themes. From the window manager to the terminal, from the icons to the wallpaper, every detail has been invited to attend the same occasion.

## 🎨 The Four Seasons

| Theme | Character | Icons | Cursor |
|:---|:---|:---|:---|
| **Apricity** | Winter sunlight | Gruvbox-Plus-Dark | apricity |
| **Viridescent** | The emerald garden | viridescent-i | viridescent |
| **Everblush** | A gentle verdant hue | BeautyLine | everblush |
| **Rubescent** | Crimson elegance | rubescent-i | rubescent |

Change thy appearance with the following commands:

```bash
~/.config/themes/picker.sh
```

Or summon a particular season:

```bash
~/.config/themes/switch.sh rubescent
```

## 🏰 The Household

| Department | Servants |
|:---|:---|
| Window Management | bspwm, sxhkd |
| Compositor | picom |
| Launcher & Menus | Rofi, jgmenu |
| Notifications | Dunst |
| Terminals | Kitty, Ghostty |
| Browser & Editor | qutebrowser, Neovim |
| File Management | Thunar, Yazi |
| Shell | Bash, Starship, zoxide, McFly, Carapace |
| Media | mpv, nsxiv |
| Appearance | GTK, custom icons, cursors and wallpapers |

The estate also includes a BlackArch application menu and a collection of custom desktop scripts.

## 🖼️ Portraits of the Estate

<div align="center">

**The Theme Gallery**

![Theme Picker](asset/theme-widget.png)

**The Wallpaper Gallery**

![Wallpaper Picker](asset/walpapper-widget.png)

**Rubescent Rofi**

![Rofi Rubescent](asset/rofi-rubescent.png)

**The BlackArch Menu**

![BlackArch Menu](asset/blackarch-menu.png)

</div>

## 📜 Installation

Designed exclusively for **Arch Linux**.

First, acquire the estate:

```bash
git clone https://github.com/thenonesuch/Opulentissima.git
cd Opulentissima
```

**Full Installation**

Install the packages, configure the repositories, and deploy the desktop:

```bash
./install.sh --packages rubescent
```

The installer shall configure Chaotic-AUR and BlackArch, install the required package collections, prompt for graphics hardware, and deploy the selected desktop theme.

**Configuration Only**

Already possess the necessary packages? Deploy the dotfiles without the package installation process:

```bash
./install.sh everblush
```

**Change Thy Theme**

```bash
~/.config/themes/picker.sh
```

Available themes: `apricity`, `viridescent`, `everblush`, and `rubescent`.

## ⚜️ A Word of Caution

- Arch Linux and X11 are required by the current installation scripts.
- The full installer modifies `/etc/pacman.conf` and may install graphics drivers.
- Existing matching configurations are backed up before deployment.
- Failed package operations are retried indefinitely. Inspect the installer before proceeding.
- Enabling BlackArch does not install its entire collection of tools.

Prudence, as ever, is a virtue. Review `install.sh` before granting it administrative privileges.

## 📖 Repository Structure

```text
Opulentissima/
├── Config/       # Desktop and application configurations
├── Home/         # Home directory dotfiles
├── Local/        # Local user assets and icons
├── asset/        # Repository screenshots
├── install.sh    # Installation script
├── packages.txt  # Package reference
├── repo.txt      # Repository package reference
├── aur.txt       # AUR package reference
├── LICENSE
└── README.md
```

## 🎩 The Patron

<div align="center">

**[thenonesuch](https://github.com/thenonesuch)**

*Est. whenever the pursuit of elegance began.*

*May thy desktop remain ever distinguished.*

</div>
