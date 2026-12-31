#!/bin/bash
set -e
cd "$(dirname "$0")"

R=$'\e[31m'; G=$'\e[32m'; Y=$'\e[33m'; B=$'\e[34m'
M=$'\e[35m'; C=$'\e[36m'; W=$'\e[1m'; N=$'\e[0m'

REPO_PKGS=(
  bspwm sxhkd picom rofi dunst kitty ghostty qutebrowser neovim
  jgmenu xsettingsd udiskie clipcat tumbler lxqt-policykit
  thunar thunar-volman thunar-archive-plugin file-roller
  mpv pavucontrol pamixer brightnessctl maim xclip xsel
  eza starship zoxide mcfly thefuck htop fastfetch yazi nsxiv
  beautyline papirus-icon-theme xcursor-themes curl jq git
  xorg-server xorg-xinit xorg-xrandr xorg-xsetroot xorg-xinput
  pipewire pipewire-pulse wireplumber polkit
  ttf-jetbrains-mono-nerd ttf-firacode-nerd ttf-cascadia-code-nerd
  ttf-iosevka-nerd ttf-iosevkaterm-nerd ttf-hack-nerd
  ttf-ibmplex-mono-nerd ttf-victor-mono-nerd ttf-lilex-nerd
  ttf-meslo-nerd ttf-mononoki-nerd ttf-roboto-mono-nerd
  ttf-sourcecodepro-nerd ttf-inconsolata-nerd
  ttf-nerd-fonts-symbols ttf-nerd-fonts-symbols-common
  noto-fonts noto-fonts-cjk noto-fonts-emoji
  adobe-source-han-sans-otc-fonts adobe-source-han-serif-otc-fonts
  otf-ipafont ttf-arphic-ukai ttf-arphic-uming wqy-zenhei
  otf-latinmodern-math otf-libertinus otf-stix
  ttf-dejavu ttf-liberation ttf-opensans adwaita-fonts
)
AUR_PKGS=(nitrogen gruvbox-plus-icon-theme carapace-bin pay-respects)

STEP=0; TOTAL=6
[ "$1" = "--packages" ] && TOTAL=11

banner() {
  echo "${M}${W}"
  echo "  ██████╗ ███████╗██████╗ ██╗    ██╗███╗   ███╗"
  echo "  ██╔══██╗██╔════╝██╔══██╗██║    ██║████╗ ████║"
  echo "  ██████╔╝███████╗██████╔╝██║ █╗ ██║██╔████╔██║"
  echo "  ██╔══██╗╚════██║██╔═══╝ ██║███╗██║██║╚██╔╝██║"
  echo "  ██████╔╝███████║██║     ╚███╔███╔╝██║ ╚═╝ ██║"
  echo "  ╚═════╝ ╚══════╝╚═╝      ╚══╝╚══╝ ╚═╝     ╚═╝"
  echo "${N}  🎩 ${C}Thy Dotfiles, Installed With Utter Contempt For Thy Time${N}"
  echo "  🕯️  apricity / viridescent / everblush / rubescent"
  echo
}
step() { STEP=$((STEP+1)); echo; echo "${B}${W}[$STEP/$TOTAL]${N} ${W}$1${N}"; }
ok()   { echo "  ${G}✔${N} $1"; }
warn() { echo "  ${Y}⚠${N} $1"; }
err()  { echo "  ${R}✘${N} $1"; }
info() { echo "  ${C}➜${N} $1"; }

trap 'echo; err "🏃 Thou hast fled by Ctrl+C. Cowardice, yet understandable."; exit 130' INT

install_retry() {
  local attempt=1
  while true; do
    if "$@"; then return 0; fi
    err "💀 Attempt #$attempt hath perished: $*"
    warn "🔄 Performing pacman -Syy, as one does when all hope is lost..."
    sudo pacman -Syy || warn "🪦 Even the synchronisation hath died. We persist regardless."
    attempt=$((attempt+1))
    warn "⏳ Retrying in 3 seconds. Ctrl+C remains thy only escape, dear peasant."
    sleep 3
  done
}

install_list() {
  local -n pkgs=$1
  info "📦 ${#pkgs[@]} packages shall be foisted upon thee: ${pkgs[*]}"
  local i=0
  for pkg in "${pkgs[@]}"; do
    i=$((i+1))
    if pacman -Qq "$pkg" >/dev/null 2>&1; then
      echo "  ${C}[$i/${#pkgs[@]}]${N} 📦 $pkg ${Y}(already present, how dull, skipping)${N}"
    else
      echo "  ${C}[$i/${#pkgs[@]}]${N} ⚙️  ${W}Installing $pkg${N}, do try to contain thy excitement..."
      install_retry "${@:2}" "$pkg"
      ok "🎉 $pkg hath arrived. Trumpets, presumably."
    fi
  done
}

banner

if [ "$1" = "--packages" ]; then
  step "🔐 Surrender Thy Password"
  info "🗝️  sudo requireth thy secret. Type it, we shall pretend not to watch."
  sudo -v
  while true; do sudo -n true; sleep 50; kill -0 "$$" || exit; done 2>/dev/null &
  ok "👑 sudo is thine. Try not to destroy the kingdom."

  step "🏰 Annexing Chaotic-AUR & BlackArch Into /etc/pacman.conf"
  if grep -q "chaotic-aur" /etc/pacman.conf; then
    ok "🌀 Chaotic-AUR already resideth here. How organised of thee."
  else
    info "🌀 Importing the Chaotic key, very mysterious..."
    sudo pacman-key --recv-key 3056513887B78AEB --keyserver keyserver.ubuntu.com
    sudo pacman-key --lsign-key 3056513887B78AEB
    sudo pacman -U --noconfirm \
      'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-keyring.pkg.tar.zst' \
      'https://cdn-mirror.chaotic.cx/chaotic-aur/chaotic-mirrorlist.pkg.tar.zst'
    echo -e "\n[chaotic-aur]\nInclude = /etc/pacman.d/chaotic-mirrorlist" | sudo tee -a /etc/pacman.conf
    ok "🌀 Chaotic-AUR hath been annexed."
  fi
  if grep -q "blackarch" /etc/pacman.conf; then
    ok "🖤 BlackArch already lurking. Naturally."
  else
    info "🖤 Fetching BlackArch strap.sh, for thy totally legitimate purposes..."
    curl -O https://blackarch.org/strap.sh
    chmod +x strap.sh
    sudo ./strap.sh
    rm -f strap.sh
    ok "🖤 BlackArch hath joined the court."
  fi
  info "🔄 Synchronising databases, thrilling stuff..."
  install_retry sudo pacman -Syy
  grep -E "^\[(chaotic-aur|blackarch)\]" /etc/pacman.conf
  info "🦜 Installing paru & yay, thy AUR butlers..."
  install_retry sudo pacman -S --needed --noconfirm paru yay
  ok "🦜 paru & yay stand ready to serve."

  step "🎮 Choose Thy Graphics Card, Noble Gamer"
  echo "  ${W}1${N}) 🟢 NVIDIA 580xx  ${C}(dkms + utils + settings + opencl + lib32)${N}"
  echo "  ${W}2${N}) 🔵 Intel         ${C}(mesa + vulkan-intel + media driver)${N}"
  echo "  ${W}3${N}) 🔴 AMD           ${C}(mesa + vulkan-radeon + amdgpu)${N}"
  echo "  💡 Combine with commas, e.g. ${C}1,2${N} or ${C}1,2,3${N} if thou art truly indecisive"
  read -rp "  🎩 Thy choice [1/2/3]: " GPU_CHOICE
  info "📜 Thou hast chosen: ${GPU_CHOICE:-nothing, bold strategy}"

  GPU_PKGS=()
  case ",$GPU_CHOICE," in *,1,*)
    info "🟢 NVIDIA. Of course. The wallet weeps."
    GPU_PKGS+=(dkms nvidia-580xx-dkms nvidia-580xx-utils nvidia-580xx-settings
      opencl-nvidia-580xx lib32-nvidia-580xx-utils lib32-opencl-nvidia-580xx) ;;
  esac
  case ",$GPU_CHOICE," in *,2,*)
    info "🔵 Intel graphics. Integrated, like thy disappointment."
    GPU_PKGS+=(mesa lib32-mesa vulkan-intel lib32-vulkan-intel
      intel-media-driver libva-intel-driver) ;;
  esac
  case ",$GPU_CHOICE," in *,3,*)
    info "🔴 AMD. Mesa shall carry thee, as always."
    GPU_PKGS+=(mesa lib32-mesa vulkan-radeon lib32-vulkan-radeon
      xf86-video-amdgpu libva-mesa-driver mesa-vdpau) ;;
  esac

  case ",$GPU_CHOICE," in *,1,*)
    info "🐧 Thy running kernel: $(uname -r)"
    KERNEL_HEADERS=()
    for k in linux linux-lts linux-zen linux-hardened linux-rt linux-rt-lts; do
      if pacman -Qq "$k" >/dev/null 2>&1; then
        info "🔍 Kernel detected: $k, therefore headers: $k-headers. Elementary."
        KERNEL_HEADERS+=("$k-headers")
      fi
    done
    if [ ${#KERNEL_HEADERS[@]} -eq 0 ]; then
      case "$(uname -r)" in
        *zen*)      KERNEL_HEADERS=(linux-zen-headers) ;;
        *lts*)      KERNEL_HEADERS=(linux-lts-headers) ;;
        *hardened*) KERNEL_HEADERS=(linux-hardened-headers) ;;
        *rt*)       KERNEL_HEADERS=(linux-rt-headers) ;;
        *)          KERNEL_HEADERS=(linux-headers) ;;
      esac
      warn "🤷 Exotic kernel. Guessing headers: ${KERNEL_HEADERS[*]}. Pray."
    fi
    info "🧠 Headers first, driver second. Unlike thy life choices."
    install_list KERNEL_HEADERS sudo pacman -S --needed --noconfirm
    ;;
  esac

  if [ ${#GPU_PKGS[@]} -eq 0 ]; then
    warn "🖥️  No GPU chosen. Enjoy thy framebuffer, caveman."
  else
    install_list GPU_PKGS sudo pacman -S --needed --noconfirm
  fi

  step "📦 Installing Repository Packages"
  install_list REPO_PKGS sudo pacman -S --needed --noconfirm

  step "🦜 Installing AUR Packages"
  install_list AUR_PKGS paru -S --needed --noconfirm
fi

step "🗄️  Backing Up Thy Old Configs"
BACKUP="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP"
for d in Config/*; do
  name=$(basename "$d")
  [ -e "$HOME/.config/$name" ] && cp -rv "$HOME/.config/$name" "$BACKUP/" || true
done
ok "🗄️  Thy past mistakes preserved in $BACKUP"

step "📂 Copying Configs, Verbosely, As Demanded"
mkdir -p ~/.config ~/.local/share
info "📁 Config/ -> ~/.config/"
cp -rv Config/* ~/.config/
info "📁 Local/share/ -> ~/.local/share/ (yes, all 621 icons, enjoy the scroll)"
cp -rv Local/share/* ~/.local/share/
info "🏠 Home/ -> ~/"
cp -v Home/.bashrc Home/.bash_profile Home/.xinitrc Home/.Xresources ~/
[ -f Home/.gitconfig ] && cp -vn Home/.gitconfig ~/ || true
ok "📂 Everything copied. Thy terminal hath suffered enough. Almost."

step "🔑 Granting Executable Permissions"
chmod -v +x ~/.config/bspwm/bspwmrc ~/.config/bspwm/bin/* \
         ~/.config/themes/*.sh ~/.config/themes/bspwm/*.sh \
         ~/.config/bin/* 2>/dev/null || true
ok "🔑 Scripts may now run. God help us all."

step "🔗 Forging Symlinks"
ln -sfv ~/.config/themes/qutebrowser/current.py ~/.config/qutebrowser/config.py
ln -sfnv ~/.local/share/icons/apricity ~/.local/share/icons/viridescent
ok "🔗 Links forged, chains metaphorical."

step "🎨 Applying Theme"
THEME="rubescent"
[ "$1" != "--packages" ] && [ -n "$1" ] && THEME="$1"
[ "$1" = "--packages" ] && [ -n "$2" ] && THEME="$2"
info "🎨 Theme: $THEME. Exquisite taste, allegedly."
bash ~/.config/themes/switch.sh "$THEME" && ok "🎨 $THEME reigneth supreme." \
  || warn "🎨 switch.sh hath failed. Run it thyself, peasant."

step "🖼️  Fetching 500 Anime Wallpapers From Wallhaven's Toplist"
WALLDIR="$HOME/Pictures/Wallpapers"
mkdir -p "$WALLDIR"
info "🖼️  Destination: $WALLDIR"
info "🖼️  Already hoarded: $(ls "$WALLDIR" 2>/dev/null | wc -l) files"
count=0
for page in $(seq 1 21); do
  info "📄 Page $page/21. Still watching? Admirable stamina."
  urls=$(curl -s "https://wallhaven.cc/api/v1/search?q=anime&categories=010&purity=100&sorting=toplist&topRange=1M&atleast=1920x1080&page=$page" | jq -r '.data[].path')
  if [ -z "$urls" ]; then
    warn "📄 Page $page returned nothing. Wallhaven hath forsaken thee, briefly."
    continue
  fi
  for url in $urls; do
    file="$WALLDIR/$(basename "$url")"
    count=$((count+1))
    if [ -f "$file" ]; then
      echo "  ${C}[$count/500]${N} 🖼️  $(basename "$url") ${Y}(already thine, skipping)${N}"
    else
      echo "  ${C}[$count/500]${N} ⬇️  Downloading $(basename "$url")..."
      curl -sL -o "$file" "$url" && ok "🖼️  $(basename "$url")" \
        || { err "💀 Failed $(basename "$url"), moving on with dignity"; rm -f "$file"; }
    fi
  done
done
ok "🖼️  Thy hoard now counteth $(ls "$WALLDIR" | wc -l) wallpapers."

echo
echo "${G}${W}  👑 ✔ It Is Done, Your Majesty.${N}"
echo "  🚪 Logout and return, or simply run ${C}startx${N} like a savage"
echo "  🎨 Change theme: ${C}~/.config/themes/picker.sh${N}"
echo
