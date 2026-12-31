#!/bin/bash
# ⚜ The BlackArch Arsenal ⚜
# Some two thousand instruments of dubious intent,
# presented through rofi with impeccable manners.

MENU="$HOME/.config/bspwm/config/menu.xml"
NS="ns=http://openbox.org/3.4/menu"
THEME="$HOME/.config/themes/rofi/blackarch.rasi"
LOG="/tmp/blackarch-rofi.log"

declare -A ICONS=(
    ["terminals"]="🖥️"    ["browsers"]="🌐"       ["network"]="🌐"
    ["anti-forensic"]="🧹" ["automation"]="⚙️"     ["automobile"]="🚗"
    ["backdoor"]="🚪"      ["binary"]="🔢"          ["bluetooth"]="🔵"
    ["code-audit"]="🔬"    ["config"]="🔧"          ["cracker"]="🔓"
    ["crypto"]="🔐"        ["database"]="🗄️"        ["debugger"]="🐛"
    ["decompiler"]="📂"    ["defensive"]="🛡️"       ["disassembler"]="🔩"
    ["dos"]="💣"           ["drone"]="🚁"           ["exploitation"]="💥"
    ["fingerprint"]="👁️"  ["firmware"]="💾"         ["forensic"]="🔍"
    ["fuzzer"]="🎲"        ["gpu"]="🎮"             ["hardware"]="🔌"
    ["honeypot"]="🍯"      ["ids"]="🚨"             ["keylogger"]="⌨️"
    ["malware"]="🦠"       ["misc"]="📌"            ["mobile"]="📱"
    ["networking"]="🌍"    ["nfc"]="📡"             ["packer"]="🗜️"
    ["proxy"]="🔀"         ["radio"]="📻"           ["recon"]="🕵️"
    ["reversing"]="🔄"     ["scanner"]="🔭"         ["sniffer"]="👂"
    ["social"]="👥"        ["spoof"]="🎭"           ["stego"]="🖼️"
    ["tunnel"]="🕳️"       ["unpacker"]="📤"         ["voip"]="📞"
    ["webapp"]="🕸️"       ["windows"]="🪟"          ["wireless"]="📶"
)

# Two entries per instrument: the category above, the tool below,
# parted by \x01, a separator more reliable than \0.
# Entities are decoded before parsing, lest &gt; spoil the affair.
LIST=$(while IFS= read -r line; do
    cat="${line% > *}"
    tool="${line#* > }"
    icon="${ICONS[$cat]:-❓}"
    printf "%s %s\n%s\x01" "$icon" "$cat" "$tool"
done < <(xmlstarlet sel -N "$NS" -t \
    -m "//ns:item[@label]" \
    -v "concat(parent::ns:menu/@label, ' > ', @label)" -n \
    "$MENU" \
    | sed 's/&gt;/>/g; s/&lt;/</g; s/&amp;/\&/g' \
    | sort -u))

CHOICE=$(printf "%s" "$LIST" | rofi \
    -dmenu -i \
    -sep $'\x01' \
    -eh 2 \
    -p "⚜ The BlackArch Arsenal" \
    -theme "$THEME")

[ -z "$CHOICE" ] && exit

# The first line bears icon and category; the second, the instrument.
ICON_CAT="${CHOICE%%$'\n'*}"
LABEL="${CHOICE#*$'\n'}"
CAT="${ICON_CAT#* }"

CMD=$(xmlstarlet sel -N "$NS" \
    --var cat "'$CAT'" --var label "'$LABEL'" -t \
    -m '(//ns:menu[@label=$cat]/ns:item[@label=$label])[1]/ns:action/ns:command' \
    -v "." -n "$MENU")

{
    echo "=== $(date) ==="
    echo "CATEGORY : $CAT"
    echo "TOOL     : $LABEL"
    echo "COMMAND  : $CMD"
} >> "$LOG"

[ -z "$CMD" ] && { echo "Alas, no command was found." >> "$LOG"; exit 1; }

export DISPLAY="${DISPLAY:-:0}"
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$PATH"

setsid bash -c "$CMD" >> "$LOG" 2>&1 &
disown
