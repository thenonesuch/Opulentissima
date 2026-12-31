# ============================================================
# QUTEBROWSER CONFIGURATION
# Theme     : Viridescent
# Backend   : QtWebEngine
# Platform  : Arch Linux
# WM        : bspwm
# ============================================================


# ============================================================
# CONFIGURATION LOADING
# ============================================================

# Load GUI settings first.
# Settings below take precedence over autoconfig.yml.
config.load_autoconfig()


# ============================================================
# SECURITY & PRIVACY
# ============================================================

# Chromium sandbox
c.qt.chromium.sandboxing = "enable-all"

# JavaScript
c.content.javascript.enabled = True
c.content.javascript.clipboard = "none"

# Fingerprinting protection
c.content.canvas_reading = False
c.content.webgl = False
c.content.plugins = False

# Device permissions
c.content.geolocation = False
c.content.desktop_capture = False
c.content.media.audio_capture = False
c.content.media.video_capture = False

# Website notifications -> dunst
c.content.notifications.enabled = True
c.content.notifications.presenter = "libnotify"
config.set("content.notifications.enabled", True, "https://web.whatsapp.com")

# WebRTC
c.content.webrtc_ip_handling_policy = "default-public-interface-only"

# HTTP headers
c.content.headers.referer = "same-domain"
c.content.headers.do_not_track = True

# Cookies
c.content.cookies.accept = "no-3rdparty"
c.content.cookies.store = True

# Prevent automatic video playback
c.content.autoplay = False


# ============================================================
# AD BLOCKING
# ============================================================

c.content.blocking.enabled = True

# Use ABP blocker when available.
# Fall back to hosts blocking otherwise.
c.content.blocking.method = "auto"

# Official qutebrowser defaults: EasyList + EasyPrivacy.
# No historical uAssets archives or duplicate filter entries.
c.content.blocking.adblock.lists = [
    "https://easylist.to/easylist/easylist.txt",
    "https://easylist.to/easylist/easyprivacy.txt",
]


# ============================================================
# PDF & DOWNLOADS
# ============================================================

c.content.pdfjs = True

# Open downloaded files using Thunar
c.downloads.open_dispatcher = "thunar {}"


# ============================================================
# EVERBLUSH COLOR PALETTE
# ============================================================

BG          = "#0c0c12"
BG_DARK     = "#07070c"
BG_LIGHT    = "#222233"
BG_SOFT     = "#2a2a3d"

FG          = "#f0f0ff"
FG_MUTED    = "#9a9ab2"
COMMENT     = "#8a8aa2"

RED         = "#ff004c"
GREEN       = "#ade60b"
YELLOW      = "#ffe600"
ORANGE      = "#ff8c00"
BLUE        = "#00d4ff"
PURPLE      = "#b400ff"
CYAN        = "#00ffc8"

# Transparent tab backgrounds
TAB_CLEAR   = "rgba(12, 12, 18, 0)"


# ============================================================
# WEBPAGE DARK MODE
# ============================================================

c.colors.webpage.bg = BG

c.colors.webpage.darkmode.enabled = True
c.colors.webpage.darkmode.algorithm = "lightness-cielab"
c.colors.webpage.darkmode.policy.images = "never"


# ============================================================
# STATUSBAR
# ============================================================

c.colors.statusbar.normal.bg = BG
c.colors.statusbar.normal.fg = FG

c.colors.statusbar.insert.bg = BG_LIGHT
c.colors.statusbar.insert.fg = GREEN

c.colors.statusbar.command.bg = BG_DARK
c.colors.statusbar.command.fg = FG

c.colors.statusbar.private.bg = BG_DARK
c.colors.statusbar.private.fg = PURPLE

c.colors.statusbar.passthrough.bg = BG_LIGHT
c.colors.statusbar.passthrough.fg = YELLOW

c.colors.statusbar.progress.bg = GREEN

# URL colors
c.colors.statusbar.url.fg = FG
c.colors.statusbar.url.hover.fg = CYAN
c.colors.statusbar.url.success.http.fg = FG_MUTED
c.colors.statusbar.url.success.https.fg = GREEN
c.colors.statusbar.url.warn.fg = YELLOW
c.colors.statusbar.url.error.fg = RED


# ============================================================
# TABS
# ============================================================

c.colors.tabs.bar.bg = BG_DARK

# Unselected tabs
c.colors.tabs.even.bg = TAB_CLEAR
c.colors.tabs.even.fg = FG_MUTED

c.colors.tabs.odd.bg = TAB_CLEAR
c.colors.tabs.odd.fg = FG_MUTED

# Selected tabs
c.colors.tabs.selected.even.bg = TAB_CLEAR
c.colors.tabs.selected.even.fg = FG

c.colors.tabs.selected.odd.bg = TAB_CLEAR
c.colors.tabs.selected.odd.fg = FG

# Pinned tabs
c.colors.tabs.pinned.even.bg = TAB_CLEAR
c.colors.tabs.pinned.even.fg = CYAN

c.colors.tabs.pinned.odd.bg = TAB_CLEAR
c.colors.tabs.pinned.odd.fg = CYAN

c.colors.tabs.pinned.selected.even.bg = TAB_CLEAR
c.colors.tabs.pinned.selected.even.fg = GREEN

c.colors.tabs.pinned.selected.odd.bg = TAB_CLEAR
c.colors.tabs.pinned.selected.odd.fg = GREEN

# Tab loading indicator
c.colors.tabs.indicator.start = GREEN
c.colors.tabs.indicator.stop = CYAN
c.colors.tabs.indicator.error = RED


# ============================================================
# COMPLETION / COMMAND PROMPT
# ============================================================

c.colors.completion.fg = FG

c.colors.completion.even.bg = BG
c.colors.completion.odd.bg = BG_DARK

c.colors.completion.category.bg = BG_LIGHT
c.colors.completion.category.fg = CYAN

c.colors.completion.item.selected.bg = BG_SOFT
c.colors.completion.item.selected.fg = FG
c.colors.completion.item.selected.match.fg = YELLOW

c.colors.completion.match.fg = GREEN

c.colors.completion.scrollbar.bg = BG_DARK
c.colors.completion.scrollbar.fg = BG_SOFT


# ============================================================
# DOWNLOAD COLORS
# ============================================================

c.colors.downloads.bar.bg = BG_DARK

c.colors.downloads.start.bg = BG_LIGHT
c.colors.downloads.start.fg = GREEN

c.colors.downloads.stop.bg = BG_LIGHT
c.colors.downloads.stop.fg = FG

c.colors.downloads.error.bg = BG_LIGHT
c.colors.downloads.error.fg = RED


# ============================================================
# MESSAGES
# ============================================================

c.colors.messages.error.bg = BG_LIGHT
c.colors.messages.error.border = RED
c.colors.messages.error.fg = RED

c.colors.messages.info.bg = BG_LIGHT
c.colors.messages.info.border = BLUE
c.colors.messages.info.fg = BLUE

c.colors.messages.warning.bg = BG_LIGHT
c.colors.messages.warning.border = YELLOW
c.colors.messages.warning.fg = YELLOW


# ============================================================
# HINTS & KEYHINT
# ============================================================

c.colors.hints.bg = YELLOW
c.colors.hints.fg = BG_DARK
c.colors.hints.match.fg = RED

c.colors.keyhint.bg = BG_LIGHT
c.colors.keyhint.fg = FG
c.colors.keyhint.suffix.fg = CYAN


# ============================================================
# CONTEXT MENU
# ============================================================

c.colors.contextmenu.menu.bg = BG_DARK
c.colors.contextmenu.menu.fg = FG

c.colors.contextmenu.selected.bg = BG_LIGHT
c.colors.contextmenu.selected.fg = GREEN

c.colors.contextmenu.disabled.bg = BG_DARK
c.colors.contextmenu.disabled.fg = COMMENT


# ============================================================
# TOOLTIP
# ============================================================

c.colors.tooltip.bg = BG_LIGHT
c.colors.tooltip.fg = FG


# ============================================================
# USER STYLESHEETS
# ============================================================

# Do not load the previous blackred.css stylesheet.
c.content.user_stylesheets = []


# ============================================================
# TAB & STATUSBAR BEHAVIOUR
# ============================================================

c.tabs.position = "top"
c.tabs.show = "multiple"

c.statusbar.show = "always"


# ============================================================
# KEYBINDINGS
# ============================================================

config.bind("=", "cmd-set-text -s :open")
config.bind("h", "history")

config.bind("T", "hint links tab")

config.bind("pp", "open -- {clipboard}")
config.bind("pt", "open -t -- {clipboard}")
config.bind("pP", "open -- {primary}")

config.bind("gJ", "tab-move +")
config.bind("gK", "tab-move -")
config.bind("gm", "tab-move")

config.bind("tH", "config-cycle tabs.show multiple never")
config.bind("sH", "config-cycle statusbar.show always never")
config.bind("tT", "config-cycle tabs.position top left")

config.bind("<Ctrl-r>", "config-source")

config.bind(
    "tdm",
    "config-cycle colors.webpage.darkmode.enabled true false"
)


# ============================================================
# END
# ============================================================

c.content.user_stylesheets = [str(config.configdir / 'styles' / 'youtube-tweaks.css')]
