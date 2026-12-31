<div align="center">

# 🎩 BSPWM

## *As Curated by a Gentleman of Questionable Sanity*

### Four themes. Five hundred wallpapers. One installer with absolutely no patience for failure.

[Arch](https://img.shields.io/badge/Arch-Linux-1793D1?style=for-the-badge&logo=arch-linux&logoColor=white)
[BSPWM](https://img.shields.io/badge/Window%20Manager-BSPWM-2E3440?style=for-the-badge)
[Shell](https://img.shields.io/badge/Shell-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
[Dandy](https://img.shields.io/badge/Dandy-Excessively%20So-C9A227?style=for-the-badge)

*A dandyish desktop for the modern dandy: impeccably dressed, faintly sarcastic, and considerably faster than thou.*

</div>

---

## 📜 Pray Tell, What Is This Contraption?

This, dear visitor, is a **bspwm** desktop for Arch Linux, assembled over many sleepless evenings and seasoned with four interchangeable themes. A single command alters the entire countenance of the machine: window borders, bar, launcher, notifications, terminal, browser, icons, and even the humble cursor, which previously answered to the name *Danheng* for reasons nobody shall discuss.

It is, in short, a tiling window manager wearing a tailored suit. Every window knows its place. Every colour has been argued over. Every script speaks Victorian English whilst insulting thee, gently, for thy own motivation.

## 🎩 For Whom Is This Finery Intended?

For **everyone**, technically. The installer asks one question concerning thy graphics card and thereafter conducts the affair like a competent valet.

Yet let us be candid regarding who shall feel most at home:

- **🛡️ The cybersecurity practitioner**, for BlackArch is annexed automatically, its entire arsenal a mere `pacman -S` away, whilst the desktop remains light enough to surrender every last cycle to thy tools.
- **💻 The programmer**, for Neovim, Kitty, Ghostty, and qutebrowser arrive pre-dressed in matching themes; the shell is armed with Zoxide, McFly, Carapace, and Starship; and the typography includes every Nerd Font worth naming.
- **🪞 The dandy**, who believes a desktop, much like a waistcoat, ought to change with the season and be judged by strangers.
- **🐧 The Arch enjoyer**, who reinstalls for sport and has grown weary of rebuilding the same rice by hand like a medieval peasant.

Should thou merely desire a desktop that works, and looks devastating whilst doing so, thou art equally welcome. We are not gatekeepers. We are merely better dressed.

## 🌿 The Four Seasons of This Wardrobe

| 🎨 Theme | 🕯️ Character | 🖼️ Icons | 🖱️ Cursor |
| --- | --- | --- | --- |
| **Apricity** | The warmth of winter sunlight | Gruvbox-Plus-Dark | apricity |
| **Viridescent** | Green, becoming greener | viridescent-i | viridescent |
| **Everblush** | A blush that never fades | BeautyLine | everblush |
| **Rubescent** | Reddening, dramatically | rubescent-i | rubescent |

Changing theme repainteth everything at once: bspwm borders, bar, rofi, dunst, Kitty, Ghostty, qutebrowser, GTK, icons, and cursor.

No stragglers. No mismatched socks.

## 🖼️ A Glimpse, Before Thou Committest

| 🎨 The Theme Picker | 🌆 The Wallpaper Picker |
| --- | --- |
| ![Theme widget](asset/theme-widget.png) | ![Wallpaper widget](asset/walpapper-widget.png) |

*Yes, the widgets match the theme as well. We checked. Twice.*

And the launcher, dressed for the occasion. This is but **one** of the four: rubescent, the reddening one. The other three maintain wardrobes of their own.

<div align="center">

![Rofi, rubescent edition](asset/rofi-rubescent.png)

</div>

And for the cybersecurity practitioner in the audience, the BlackArch menu: an entire arsenal concealed behind one elegant little launcher. Hundreds of tools, and not a moment of terminal archaeology.

<div align="center">

![BlackArch menu](asset/blackarch-menu.png)

</div>

## 🧰 The Court and Its Servants

| 🏰 Department | 👑 Servants |
| --- | --- |
| **Window management** | bspwm, sxhkd, picom, jgmenu, xsettingsd |
| **Launcher and proclamations** | rofi, dunst |
| **Terminal and browser** | kitty, ghostty, qutebrowser, neovim |
| **Shell entourage** | starship, eza, zoxide, mcfly, thefuck, carapace, pay-respects, yazi, fastfetch, htop |
| **Files and media** | thunar, udiskie, file-roller, tumbler, nsxiv, mpv, pavucontrol |
| **Clipboard and screenshots** | clipcat, maim, xclip, xsel |
| **Typography** | JetBrains Mono, Fira Code, Cascadia, Iosevka, and kin, all Nerd; Noto CJK, Source Han, IPA, and WQY for Chinese, Japanese, and Korean; Libertinus and STIX for the scholars |
| **Repositories** | Chaotic-AUR and BlackArch, annexed automatically |
| **AUR butlers** | paru and yay, installed from Chaotic like civilised folk |
| **Wallpapers** | 500 anime pieces from Wallhaven's monthly toplist, fetched fresh |

## 🗂️ Anatomy of the Estate

Nothing exotic. Merely well kept.

1. **Config/** — everything destined for `~/.config`: bspwm, themes, kitty, qutebrowser, rofi, dunst, picom, sxhkd, and friends.
2. **Home/** — `.bashrc`, `.xinitrc`, `.Xresources`, and kin.
3. **Local/share/** — the icons, including the 621-piece viridescent-i.
4. **asset/** — portraits of the widgets, for thy viewing pleasure.
5. **install.sh** — the valet: sarcastic, tireless, Victorian.
6. **README.md** — thou art reading it. Splendid taste.

## 👑 Installation, for the Brave

Prerequisites: a fresh Arch Linux, an internet connection, and the courage to watch a terminal scroll for a while.

```bash
git clone https://github.com/thenonesuch/Bspwm.git
cd Bspwm
./install.sh --packages rubescent
```

That single command shall, in order:

1. 🔐 Demand thy sudo password, politely, once, and keep it warm thereafter.
2. 🏰 Annex Chaotic-AUR and BlackArch into `/etc/pacman.conf`.
3. 🦜 Install paru and yay, thy AUR butlers.
4. 🎮 Ask which graphics card thou ownest: `1` NVIDIA 580xx, `2` Intel, `3` AMD, combinable with commas such as `1,2` or `1,2,3`, for hybrid machines and the chronically indecisive.
5. 🐧 Detect thy kernel, be it `linux`, `linux-zen`, `linux-lts`, `linux-hardened`, or `linux-rt`, and install the matching headers before any DKMS driver dares to build.
6. 📦 Install every package one by one, announced like guests at a ball, with `--needed --noconfirm`, skipping whatever thou already ownest.
7. 🦜 Fetch the AUR packages through paru, as nature intended.
8. 🗄️ Back up thy old configs into a timestamped folder. We are not barbarians.
9. 📂 Copy all configs verbosely with `cp -rv`. Yes, including all 621 icons. Enjoy the scroll; thou asked for this.
10. 🔑 Grant executable permissions and forge the necessary symlinks.
11. 🎨 Apply thy chosen theme, cursor and icons included.
12. 🖼️ Fetch 500 anime wallpapers from Wallhaven into `~/Pictures/Wallpapers`.

> 💀 **Should anything fail**, the installer performs `pacman -Syy` and tries again. Forever. Mirror down, database corrupted, connection severed: it persists. Ctrl+C is thy only escape, and it shall judge thee for it.

Merely wish to refresh configs and wallpapers, without packages? Simply:

```bash
./install.sh everblush
```

## 🎨 Changing Themes, as One Changes Gloves

```bash
~/.config/themes/picker.sh             # the fancy rofi picker, with portraits
~/.config/themes/switch.sh apricity    # direct, for the decisive
```

## ❓ Frequently Posed Inquiries

**Must I use Arch?**  
Yes. This is a tailored suit, not a poncho.

**What if my GPU is both Intel and NVIDIA?**  
Answer `1,2` at the prompt, like the hybrid gentleman thou art.

**What if the installer appears stuck, retrying?**  
It is not stuck. It is devoted. Examine thy connection, or press Ctrl+C, remedy the offending package, and run it again. Everything already installed shall be skipped, and wallpapers already fetched shall be kept.

**Why does the installer speak like that?**  
Because a progress bar is forgettable, whereas being politely mocked by a Victorian valet for twenty minutes is an experience. Thou wilt watch. That is rather the point.

**Where did Hidamari go?**  
It errored. It has been dismissed from the household. We do not speak of it.

## 🕯️ A Final Word

This repository is not finished, nor shall it ever truly be. Like a garden kept by a gentleman with too much taste and too little restraint, it grows more beautiful with every passing season: a colour refined here, a script sharpened there, a widget re-dressed because Tuesday demanded it.

What thou seest today is merely its current portrait. Return in a month and it shall be handsomer. Return in a year and it may be unrecognisable, yet somehow more itself than ever. Such is the nature of a rice, and of its keeper.

Fork it. Wear it. Make it thine. And should thou return to find it lovelier than thou left it, do not be surprised.

That was always the plan.

*Installed with contempt for thy time, and love for thy desktop.* 🎩

<div align="center">

**[thenonesuch](https://github.com/thenonesuch)** · *est. whenever the rice began*

</div>
