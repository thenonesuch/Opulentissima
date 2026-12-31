<div align="center">

# 🎩 Opulentissima

## *As Curated by a Gentleman of Questionable Sanity*

### Four themes. Five hundred wallpapers. One installer with absolutely no patience for failure.

![Arch](https://img.shields.io/badge/Arch-Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
![BSPWM](https://img.shields.io/badge/Window%20Manager-BSPWM-2E3440?style=for-the-badge)
![Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Dandy](https://img.shields.io/badge/Dandy-Excessively%20So-C9A227?style=for-the-badge)

*A bspwm rice that dresses well, judges you quietly, and still loads faster than your excuses.*

</div>

---

## 📜 What Is This?

A bspwm desktop for Arch Linux with four interchangeable themes. One command repaints everything at once: window borders, bar, launcher, notifications, terminal, browser, GTK, icons, and cursor. No stragglers, no mismatched socks.

Built for:

- **🛡️ Cybersecurity** — BlackArch is set up automatically, the whole arsenal one `pacman -S` away, and the desktop stays light enough to leave every cycle to your tools.
- **💻 Programming** — Neovim, Kitty, Ghostty, and qutebrowser, all themed to match. Zoxide, McFly, Carapace, and Starship in the shell.
- **🪞 Dandies** — people who think a desktop, like a waistcoat, should change with the season.
- **🐧 Arch enjoyers** — who reinstall for sport and are tired of rebuilding the same rice by hand.

Just want a desktop that works and looks good doing it? Also welcome. No gatekeeping, just better dressed.

## 🌿 The Four Themes

| 🎨 Theme | 🕯️ Character | 🖼️ Icons | 🖱️ Cursor |
| --- | --- | --- | --- |
| **Apricity** | The warmth of winter sunlight | Gruvbox-Plus-Dark | apricity |
| **Viridescent** | Green, becoming greener | viridescent-i | viridescent |
| **Everblush** | A blush that never fades | BeautyLine | everblush |
| **Rubescent** | Reddening, dramatically | rubescent-i | rubescent |

```bash
~/.config/themes/picker.sh             # rofi picker, with previews
~/.config/themes/switch.sh apricity    # direct, for the decisive
```

## 🖼️ Screenshots

| 🎨 Theme Picker | 🌆 Wallpaper Picker |
| --- | --- |
| ![Theme widget](asset/theme-widget.png) | ![Wallpaper widget](asset/walpapper-widget.png) |

*Yes, the widgets match the theme too. We checked. Twice.*

The launcher, rubescent edition. The other three themes have their own.

<div align="center">

![Rofi, rubescent edition](asset/rofi-rubescent.png)

</div>

The BlackArch menu: hundreds of tools behind one launcher, no terminal archaeology required.

<div align="center">

![BlackArch menu](asset/blackarch-menu.png)

</div>

## 🧰 What's Inside

| 🏰 Department | 👑 Servants |
| --- | --- |
| **Window management** | bspwm, sxhkd, picom, jgmenu, xsettingsd |
| **Launcher & notifications** | rofi, dunst |
| **Terminal & browser** | kitty, ghostty, qutebrowser, neovim |
| **Shell** | starship, eza, zoxide, mcfly, thefuck, carapace, pay-respects, yazi, fastfetch, htop |
| **Files & media** | thunar, udiskie, file-roller, tumbler, nsxiv, mpv, pavucontrol |
| **Clipboard & screenshots** | clipcat, maim, xclip, xsel |
| **Fonts** | JetBrains Mono, Fira Code, Cascadia, Iosevka (all Nerd); Noto CJK, Source Han, IPA, WQY; Libertinus, STIX |
| **Repositories** | Chaotic-AUR and BlackArch, added automatically |
| **AUR helpers** | paru and yay, from Chaotic |
| **Wallpapers** | 500 anime wallpapers from Wallhaven's monthly toplist |

## 🗂️ Repo Layout

1. **Config/** — everything that goes to `~/.config`
2. **Home/** — `.bashrc`, `.xinitrc`, `.Xresources`, and friends
3. **Local/share/** — icons, including the 621-piece viridescent-i
4. **asset/** — screenshots for this README
5. **install.sh** — the installer. Sarcastic, tireless, Victorian.
6. **README.md** — you're reading it. Good taste.

## 👑 Installation

You need a fresh Arch Linux and an internet connection.

```bash
git clone https://github.com/thenonesuch/Bspwm.git
cd Bspwm
./install.sh --packages rubescent
```

What it does, in order:

1. 🔐 Asks for your sudo password once and keeps it warm.
2. 🏰 Adds Chaotic-AUR and BlackArch to `/etc/pacman.conf`.
3. 🦜 Installs paru and yay.
4. 🎮 Asks about your GPU: `1` NVIDIA 580xx, `2` Intel, `3` AMD. Combine with commas (`1,2`) for hybrid setups.
5. 🐧 Detects your kernel (`linux`, `linux-zen`, `linux-lts`, `linux-hardened`, `linux-rt`) and installs matching headers before any DKMS driver builds.
6. 📦 Installs packages one by one with `--needed --noconfirm`, skipping what you already have.
7. 🦜 Installs AUR packages through paru.
8. 🗄️ Backs up your old configs to a timestamped folder. We're not barbarians.
9. 📂 Copies all configs with `cp -rv`. Yes, all 621 icons. Enjoy the scroll.
10. 🔑 Sets executable permissions and creates symlinks.
11. 🎨 Applies your chosen theme, icons and cursor included.
12. 🖼️ Downloads 500 wallpapers to `~/Pictures/Wallpapers`.

> 💀 **If something fails**, the installer runs `pacman -Syy` and retries. Forever. Mirror down, database corrupted, connection dead: it persists. Ctrl+C is your only escape, and it will judge you for it.

Just refreshing configs and wallpapers, no packages:

```bash
./install.sh everblush
```

## ❓ FAQ

**Must I use Arch?**
Yes. This is a tailored suit, not a poncho.

**My GPU is both Intel and NVIDIA?**
Answer `1,2` at the prompt.

**The installer looks stuck, retrying?**
It's not stuck, it's devoted. Check your connection, or Ctrl+C, fix the offending package, and run it again. Installed packages and downloaded wallpapers are kept.

**Why does the installer talk like that?**
A progress bar is forgettable. Being politely mocked by a Victorian valet for twenty minutes is an experience. You'll watch. That's the point.

**Where did Hidamari go?**
It errored. It has been dismissed. We don't talk about it.

## 🕯️ Final Word

This repo is never finished. A colour refined here, a script sharpened there, a widget re-dressed because Tuesday demanded it. Come back in a month and it'll be handsomer. Come back in a year and it may be unrecognisable, but somehow more itself.

Fork it. Wear it. Make it yours.

*Installed with contempt for your time, and love for your desktop.* 🎩

<div align="center">

**[thenonesuch](https://github.com/thenonesuch)** · *est. whenever the rice began*

</div>
