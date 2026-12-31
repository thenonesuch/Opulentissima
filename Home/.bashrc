
# ============================================================
# ~/.bashrc
# BlackArch | BSPWM | Bash
# ============================================================

# Interactive shells only
[[ $- != *i* ]] && return

# ============================================================
# ENVIRONMENT
# ============================================================

export EDITOR="nvim"
export VISUAL="nvim"

shopt -s checkwinsize

# ============================================================
# PATH
# ============================================================

PATHS=(
    # User binaries
    "$HOME/.local/bin"
    "$HOME/bin"
    "$HOME/.bin"

    # Haskell
    "$HOME/.ghcup/bin"
    "$HOME/.cabal/bin"

    # C / C++
    "/usr/local/bin"
    "/usr/lib/llvm/bin"

    # Java
    "/usr/lib/jvm/default/bin"

    # Rust
    "$HOME/.cargo/bin"

    # Go
    "$HOME/go/bin"

    # Node.js
    "$HOME/.npm-global/bin"

    # Ruby
    "$HOME/.gem/ruby/bin"

    # Perl
    "$HOME/perl5/bin"

    # Optional binaries
    "/opt/bin"
)

NEW_PATH=""

for p in "${PATHS[@]}"; do
    [[ -d "$p" ]] || continue

    case ":$PATH:$NEW_PATH:" in
        *":$p:"*) continue ;;
    esac

    NEW_PATH="${NEW_PATH:+$NEW_PATH:}$p"
done

PATH="${NEW_PATH:+$NEW_PATH:}$PATH"

export PATH

unset PATHS NEW_PATH p

# ============================================================
# ALIASES
# ============================================================

# Clock
alias dates='tty-clock -c -s -B -b -C 6 -f "%A, %d %B %Y" -n'
alias gagadb='psql -h 127.0.0.1 -U gaga -d gaga'
# Eza
alias ls='eza --icons=always'
alias la='eza --icons=always -a'
alias ll='eza --icons=always -lah --git'
alias tree='eza --tree --icons=always'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'
alias .....='cd ../../../..'
alias ......='cd ../../../../..'

# Editor
alias v='nvim'

# Miscellaneous
alias grep='grep --color=auto'
alias cls='clear'

# ============================================================
# ARCHIVE EXTRACTION
# ============================================================

extract() {
    if (($# == 0)); then
        printf "Usage: extract <file> [file...]\n"
        return 2
    fi

    local file archive dir base status

    for file in "$@"; do

        if [[ ! -f "$file" ]]; then
            printf "Error: '%s' is not a valid file.\n" "$file"
            continue
        fi

        archive=$(realpath -- "$file") || continue
        base="${file##*/}"

        # Determine output directory
        case "$file" in
            *.pkg.tar.zst) dir="${file%.pkg.tar.zst}" ;;
            *.tar.bz2)     dir="${file%.tar.bz2}" ;;
            *.tar.gz)      dir="${file%.tar.gz}" ;;
            *.tar.xz)      dir="${file%.tar.xz}" ;;
            *.tar.zst)     dir="${file%.tar.zst}" ;;
            *.tar.lz)      dir="${file%.tar.lz}" ;;
            *.tar.lzma)    dir="${file%.tar.lzma}" ;;
            *.tar.Z)       dir="${file%.tar.Z}" ;;
            *.tbz|*.tbz2)  dir="${file%.*}" ;;
            *.tgz)         dir="${file%.tgz}" ;;
            *.txz)         dir="${file%.txz}" ;;
            *.tzst)        dir="${file%.tzst}" ;;

            *.tar)         dir="${file%.tar}" ;;

            *.zip|*.zipx|*.7z|*.rar|*.arj|*.cab|*.ace|*.zoo)
                dir="${file%.*}"
                ;;

            *.iso|*.img|*.vdi|*.vmdk|*.vhd|*.vhdx)
                dir="${file%.*}"
                ;;

            *.deb|*.rpm|*.msi|*.exe)
                dir="${file%.*}"
                ;;

            *.gz|*.bz2|*.xz|*.zst|*.lz|*.lzma|*.lzo|*.Z)
                dir="${file%.*}"
                ;;

            *)
                printf "Unsupported archive: %s\n" "$file"
                continue
                ;;
        esac

        mkdir -p -- "$dir" || continue

        printf "\n==> Extracting: %s\n" "$file"
        printf "==> Destination: %s\n\n" "$dir"

        # Extraction
        case "$file" in

            # TAR archives
            *.tar.bz2|*.tbz|*.tbz2)
                tar -xjf "$archive" -C "$dir"
                ;;

            *.tar.gz|*.tgz)
                tar -xzf "$archive" -C "$dir"
                ;;

            *.tar.xz|*.txz)
                tar -xJf "$archive" -C "$dir"
                ;;

            *.pkg.tar.zst|*.tar.zst|*.tzst)
                tar --zstd -xf "$archive" -C "$dir"
                ;;

            *.tar.lz)
                tar --lzip -xf "$archive" -C "$dir"
                ;;

            *.tar.lzma)
                tar --lzma -xf "$archive" -C "$dir"
                ;;

            *.tar.Z)
                tar -xZf "$archive" -C "$dir"
                ;;

            *.tar)
                tar -xf "$archive" -C "$dir"
                ;;

            # ZIP
            *.zip)
                unzip "$archive" -d "$dir"
                ;;

            *.zipx|*.7z)
                7z x -bb1 -o"$dir" "$archive"
                ;;

            # Other archives
            *.rar)
                (cd -- "$dir" && unrar x "$archive")
                ;;

            *.arj)
                (cd -- "$dir" && arj x "$archive")
                ;;

            *.cab)
                cabextract -d "$dir" "$archive"
                ;;

            *.ace)
                (cd -- "$dir" && unace x "$archive")
                ;;

            *.zoo)
                (cd -- "$dir" && zoo x "$archive")
                ;;

            # Disk images and installers
            *.iso|*.img|*.vdi|*.vmdk|*.vhd|*.vhdx|*.msi|*.exe)
                7z x -bb1 -o"$dir" "$archive"
                ;;

            # Debian packages
            *.deb)
                (cd -- "$dir" && ar x "$archive")
                ;;

            # RPM packages
            *.rpm)
                if command -v rpm2cpio >/dev/null 2>&1 &&
                   command -v cpio >/dev/null 2>&1; then
                    (cd -- "$dir" && rpm2cpio "$archive" | cpio -idm)
                else
                    printf "Missing dependency: rpm2cpio or cpio\n" >&2
                    false
                fi
                ;;

            # Standalone compression
            *.gz)
                gzip -dc "$archive" > "$dir/${base%.gz}"
                ;;

            *.bz2)
                bzip2 -dc "$archive" > "$dir/${base%.bz2}"
                ;;

            *.xz)
                xz -dc "$archive" > "$dir/${base%.xz}"
                ;;

            *.zst)
                zstd -dc "$archive" > "$dir/${base%.zst}"
                ;;

            *.lz)
                lzip -dc "$archive" > "$dir/${base%.lz}"
                ;;

            *.lzma)
                unlzma -c "$archive" > "$dir/${base%.lzma}"
                ;;

            *.lzo)
                lzop -dc "$archive" > "$dir/${base%.lzo}"
                ;;

            *.Z)
                uncompress -c "$archive" > "$dir/${base%.Z}"
                ;;

        esac

        status=$?

        if ((status == 0)); then
            printf "\n==> Extraction completed: %s\n" "$file"
        else
            printf "\n==> Extraction failed: %s (exit %d)\n" "$file" "$status" >&2
        fi

    done
}

# ============================================================
# BASH COMPLETION
# ============================================================

if [[ -r /usr/share/bash-completion/bash_completion ]]; then
    source /usr/share/bash-completion/bash_completion
fi

# Bash Preexec
if [[ -r "$HOME/.bash-preexec/bash-preexec.sh" ]]; then
    source "$HOME/.bash-preexec/bash-preexec.sh"
fi

# ============================================================
# SHELL INTEGRATION
# ============================================================

init_if_available() {
    command -v "$1" >/dev/null 2>&1 || return 0
    eval "$("$@")"
}

# ============================================================
# PROMPT
# ============================================================

init_if_available starship init bash

# ============================================================
# HISTORY
# ============================================================

init_if_available mcfly init bash

# ============================================================
# DIRECTORY JUMP
# ============================================================

init_if_available zoxide init bash

# ============================================================
# COMMAND CORRECTION
# ============================================================

init_if_available thefuck --alias
init_if_available pay-respects bash

# ============================================================
# COMPLETION ENGINE
# ============================================================

init_if_available carapace _carapace bash

# ============================================================
# END OF CONFIGURATION
# ============================================================
