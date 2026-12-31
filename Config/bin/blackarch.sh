
#!/bin/bash
MENU="$HOME/.config/bin/menu.xml"
NS="ns=http://openbox.org/3.4/menu"
THEME="$HOME/.config/rofi/themes/src/alphatechnolog.rasi"
LOG="/tmp/blackarch.log"

declare -A ICONS=(
    ["terminals"]="🖤"       ["browsers"]="🕶️"        ["network"]="🧬"
    ["anti-forensic"]="🧼"    ["automation"]="⚙️"      ["automobile"]="🚗"
    ["backdoor"]="🚪"         ["binary"]="0101"        ["bluetooth"]="📡"
    ["code-audit"]="🔍"       ["config"]="⚙️"          ["cracker"]="🔓"
    ["crypto"]="🔐"           ["database"]="🗄️"        ["debugger"]="🐞"
    ["decompiler"]="📦"       ["defensive"]="🛡️"      ["disassembler"]="🧩"
    ["dos"]="💣"              ["drone"]="🛰️"           ["exploitation"]="⚔️"
    ["fingerprint"]="🫥"     ["firmware"]="💾"        ["forensic"]="🧪"
    ["fuzzer"]="🎯"           ["gpu"]="🎮"             ["hardware"]="🔌"
    ["honeypot"]="🍯"         ["ids"]="🚨"             ["keylogger"]="⌨️"
    ["malware"]="☣️"          ["misc"]="⛓️"            ["mobile"]="📱"
    ["networking"]="🌐"       ["nfc"]="📡"             ["packer"]="📦"
    ["proxy"]="🧿"            ["radio"]="📻"           ["recon"]="🕵️"
    ["reversing"]="🔄"        ["scanner"]="📡"         ["sniffer"]="👁️"
    ["social"]="👥"           ["spoof"]="🎭"           ["stego"]="🖼️"
    ["tunnel"]="🕳️"          ["unpacker"]="📤"        ["voip"]="📞"
    ["webapp"]="🕸️"           ["windows"]="🪟"          ["wireless"]="📶"
)

# FIX 1: sed decode &gt; → >  sebelum parsing
# FIX 2: \x01 sebagai entry separator (lebih reliable dari \0)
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
    -p " BlackArch" \
    -theme "$THEME")

[ -z "$CHOICE" ] && exit

# Parse 2-line: baris 1 = "ICON CATEGORY", baris 2 = tool
ICON_CAT="${CHOICE%%$'\n'*}"
LABEL="${CHOICE#*$'\n'}"
CAT="${ICON_CAT#* }"

CMD=$(xmlstarlet sel -N "$NS" -t \
    -m "(//ns:menu[@label=\"$CAT\"]/ns:item[@label=\"$LABEL\"])[1]/ns:action/ns:command" \
    -v "." -n "$MENU")

echo "=== $(date) ===" >> "$LOG"
echo "ICON_CAT : $ICON_CAT" >> "$LOG"
echo "CAT      : $CAT"      >> "$LOG"
echo "LABEL    : $LABEL"    >> "$LOG"
echo "CMD      : $CMD"      >> "$LOG"

[ -z "$CMD" ] && { echo "CMD EMPTY" >> "$LOG"; exit 1; }

export DISPLAY="${DISPLAY:-:0}"
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:$PATH"

setsid bash -c "$CMD" >> "$LOG" 2>&1 &
disown
