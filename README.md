
<div align="center">

# 🎩 Opulentissima

### *As Curated by a Gentleman of Questionable Sanity*

**Four Themes. One Desktop. An Unreasonable Devotion to Elegance.**

![Arch Linux](https://img.shields.io/badge/Arch_Linux-supported-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![BSPWM](https://img.shields.io/badge/Window_Manager-bspwm-2E3440?style=for-the-badge)
![X11](https://img.shields.io/badge/Display_Server-X11-5B8C5A?style=for-the-badge)
![Bash](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)

*A desktop that dresses well, judges quietly, and suffers no mismatched colours.*

</div>

---

## 📜 The Estate

**Opulentissima** is a bespoke Arch Linux desktop configuration built upon **bspwm and X11**.

A collection of dotfiles, applications, and custom scripts, accompanied by four coordinated themes. From window borders to terminal colours, icons to wallpapers, every detail is invited to attend the same occasion.

## 🌿 The Four Seasons

| Theme | Character | Icons | Cursor |
|:---|:---|:---|:---|
| **Apricity** | Winter sunlight | Gruvbox-Plus-Dark | apricity |
| **Viridescent** | The emerald garden | viridescent-i | viridescent |
| **Everblush** | A gentle verdant hue | BeautyLine | everblush |
| **Rubescent** | Crimson elegance | rubescent-i | rubescent |

Choose thy season:

```bash
~/.config/themes/picker.sh
```

Or command it directly:

```bash
~/.config/themes/switch.sh rubescent
```

## 🏰 The Household

| Department | Applications |
|:---|:---|
| Window Management | bspwm, sxhkd |
| Compositor & Settings | picom, xsettingsd |
| Launchers & Menus | Rofi, jgmenu |
| Notifications | Dunst |
| Terminals | Kitty, Ghostty |
| Browser & Editor | qutebrowser, Neovim |
| File Management | Thunar, udiskie, Yazi |
| Shell | Bash, Starship, eza, zoxide, McFly, Carapace |
| Media | mpv, nsxiv, pavucontrol |
| Utilities | clipcat, maim, xclip, xsel |
| Appearance | GTK, custom icons, cursors and wallpapers |

Also furnished with BlackArch menu integration and custom desktop utilities.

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

## 👑 Installation

Designed exclusively for **Arch Linux**.

First, acquire the estate:

```bash
git clone https://github.com/thenonesuch/Opulentissima.git
cd Opulentissima
```

### Full Installation

Install packages, configure repositories, select graphics hardware, and deploy the desktop:

```bash
./install.sh --packages rubescent
```

The installer shall:

1. Configure Chaotic-AUR and BlackArch repositories.
2. Install paru and yay.
3. Ask for graphics hardware selection: NVIDIA 580xx, Intel, or AMD.
4. Install the corresponding graphics packages and required NVIDIA DKMS headers.
5. Install the configured desktop and AUR packages.
6. Back up matching existing configurations.
7. Deploy desktop configurations, local assets, and home dotfiles.
8. Apply the selected theme.
9. Fetch anime wallpapers from Wallhaven into `~/Pictures/Wallpapers`.

The wallpaper count depends upon availability and successful downloads; an exact total is not guaranteed.

### Configuration Only

Already possess the necessary packages? Deploy the configurations without the package and repository installation process:

```bash
./install.sh everblush
```

### Change Thy Theme

```bash
~/.config/themes/picker.sh
```

Available themes: `apricity`, `viridescent`, `everblush`, and `rubescent`.

## ⚜️ A Word of Caution

- Arch Linux and X11 are required.
- Full installation modifies `/etc/pacman.conf` and may install graphics drivers.
- Matching existing `~/.config` entries are backed up before deployment.
- Home dotfiles such as `.bashrc`, `.bash_profile`, `.xinitrc`, and `.Xresources` may be overwritten without backup. An existing `.gitconfig` is left untouched.
- Failed package operations are retried indefinitely. Manual interruption may be necessary.
- BlackArch repository integration does not install its entire collection of tools.

Prudence, as ever, is a virtue. Review `install.sh` before granting it administrative privileges.

## 🗂️ Repository Structure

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

## 🕯️ The Patron

<div align="center">

**[thenonesuch](https://github.com/thenonesuch)**

*Est. whenever the pursuit of elegance began.*

*May thy desktop remain ever distinguished.*

</div>
