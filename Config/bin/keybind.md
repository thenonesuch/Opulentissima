# ⚜ The Keybind Ledger

> Every chord of the estate, recorded with impeccable manners.
> The ledger itself lives at `~/.config/bspwm/config/sxhkdrc`.

---

## ⚜ Applications

| Keybinding | Action |
| --- | --- |
| `Alt + N` | Neovim, opened upon its own config |

---

## ⚜ Launcher & Terminals

| Keybinding | Action |
| --- | --- |
| `Super + Space` | Rofi, dressed in the reigning theme |
| `Super + Enter` | Kitty |
| `Alt + Enter` | Ghostty, upon the NVIDIA GPU (`prime-run`) |
| `Alt + Space` | The BlackArch Arsenal |

---

## ⚜ Reload the Estate

| Keybinding | Action |
| --- | --- |
| `Super + Escape` | Reload sxhkd, the ledger read anew |
| `Super + Alt + R` | Restart bspwm in place (`bspc wm -r`) |

---

## ⚜ Window States

| Keybinding | Action |
| --- | --- |
| `Alt + F` | Fullscreen |
| `Alt + A` | Floating |
| `Alt + T` | Tiled |

---

## ⚜ Window Control

| Keybinding | Action |
| --- | --- |
| `Super + Q` | Close window |
| `Super + Alt + X` | Kill window |
| `Alt + Tab` | Return to the previous window |

---

## ⚜ Workspaces

| Keybinding | Action |
| --- | --- |
| `Super + 1-7` | Switch to workspace 1-7 |
| `Super + Shift + 1-7` | Send window to workspace 1-7 |
| `Super + Left / Right` | Previous / next workspace |

> Upon the dual arrangement, workspaces 1-5 reside in the
> 34" landscape hall, and 6-7 in the 27" portrait wing.

---

## ⚜ Brightness & Volume

| Keybinding | Action |
| --- | --- |
| `Alt + Left / Right` | Brightness down / up 5% |
| `Alt + Down / Up` | Volume down / up 5% |

---

## ⚜ Portraits of the Screen

| Keybinding | Action |
| --- | --- |
| `Super + Alt + A` | Capture a chosen region |
| `Super + Alt + S` | Capture the whole estate |
| `Super + Alt + D` | Capture the whole estate, after 3 seconds |

- Saved to `~/Pictures/screenshots/`
- Copied to the clipboard, ready to paste
- Announced with a preview in the notification

---

## ⚜ Themes & Wallpaper

| Keybinding | Action |
| --- | --- |
| `Super + Shift + X` | The Season Gallery (theme picker) |
| `Super + Shift + W` | The Portrait Gallery (wallpaper picker) |

---

## ⚜ The Menu

| Keybinding | Action |
| --- | --- |
| `Right Click` (desktop) | jgmenu |

---

## ⚜ System

| Keybinding | Action |
| --- | --- |
| `Ctrl + Super + Alt + L` | Lockscreen |
| `Ctrl + Super + Alt + R` | Reboot |
| `Ctrl + Super + Alt + P` | Poweroff |

---

## ⚜ Required Packages

```bash
sudo pacman -S bspwm sxhkd rofi kitty maim xclip brightnessctl pipewire wireplumber
