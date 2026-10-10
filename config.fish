# FISH CONFIG ---------------------------------------------

set fish_greeting               # Suppress fish intro message

# ENVIRONMENT VARIABLES -----------------------------------

export EDITOR=nvim
export TERM=xterm-kitty
export PRETTIERD_DEFAULT_CONFIG="/home/mjc/.config/nvim/lua/plugins/null_format/formatter_configs/prettier.config.js"
# export PYENV_ROOT="/home/mjc/.pyenv/"

# Vi Mode -------------------------------------------------

# Enable
function fish_user_key_bindings
    fish_vi_key_bindings
    
    # Set Ctrl-j to accept auto-suggestion
    bind -M insert \cj accept-autosuggestion
    bind \cj accept-autosuggestion
end

# Vi Cursor
set fish_cursor_default block blink
set fish_cursor_insert line
set fish_cursor_replace_one underscore

# Pyenv ----------------------------------------------------

# set -Ux PYENV_ROOT $HOME/.pyenv
# fish_add_path $PYENV_ROOT/bin
# pyenv init - | source

# Alias ----------------------------------------------------

# Terminal
alias c="clear"
alias e="exit"
alias ...="cd ../.."
alias ls="lsd --group-dirs first"
alias l="lsd -1 --group-dirs first"
alias ll="lsd -la"
alias t="touch "

# Directories
alias h="cd ~"
alias d="cd ~/Desktop"
alias docs="cd ~/Documents"
alias dl="cd ~/Downloads"
alias music="cd ~/Music"
alias pics="cd ~/Pictures"
alias vids="cd ~/Videos"
alias notes="cd ~/Dropbox/YORK_NOTES/FALL_2025_2026"

# Config Files
alias fishrc="nvim ~/.config/fish/config.fish"
alias kittyrc="nvim ~/.config/kitty/kitty.conf"
alias starshiprc="nvim ~/.config/starship.toml"
alias rc="nvim ~/.config/ranger/rc.conf"

# Nvim Config Files
alias vc="nvim ~/.config/nvim/init.lua"
alias vmap="nvim ~/.config/nvim/lua/mappings/init.lua"
alias vset="nvim ~/.config/nvim/lua/settings/init.lua"
alias vp="nvim ~/.config/nvim/lua/plugins/packer.lua"
alias vs="nvim ~/.config/nvim/lua/setinitinittings/init.lua"
alias vpc="nvim ~/.config/nvim/lua/plugins/configs.lua"
alias vcmp="nvim ~/.config/nvim/lua/plugins/cmp.lua"
alias vlsp="nvim ~/.config/nvim/lua/plugins/lsp/init.lua"
alias vnull="nvim ~/.config/nvim/lua/plugins/lsp/null_ls.lua"
alias vcol="nvim ~/.config/nvim/lua/colorschemes/init.lua"
alias vdap="nvim ~/.config/nvim/lua/plugins/dap/init.lua"
alias vf="cd ~/.config/nvim"

# Applications
alias v="nvim"
alias r="ranger"
alias hl="helix"
alias rs="redshift -O "
alias rsd="redshift -x"
alias rs2="redshift -x; redshift -O 2222 -b 0.75"
alias rs3="redshift -x; redshift -O 3333 -b 0.75"
alias C="cmatrix -C magenta"
alias yt="yt-dlp"

# Git
alias gcl="git clone "
alias gc="git commit -m "
alias gs="git status"
alias ga="git add ."
alias gp="git push"
alias lg="lazygit"

# Custom Functions -----------------------------------------

function mkcd
    set dir $argv[1]
    mkdir -p $dir
    cd $dir
end

# Pyenv (python version control) ---------------------------

eval "$(pyenv init -)" # init in terminal

# Starship Prompt ------------------------------------------

starship init fish | source

# UTILITY FUNCTIONS ========================================

function sub2txt
    set input_video $argv[1]
    set output_text (string replace -r '\.[^.]*$' '' $input_video).txt
    
    ffmpeg -i "$input_video" -map 0:s:0 -f srt - | sed -E '
        /^\s*$/d
        /^[0-9]+$/{
            N
            d
        }
        s/<[^>]+>//g
        s/^[0-9]{2}:[0-9]{2}:[0-9]{2},[0-9]{3} --> [0-9]{2}:[0-9]{2}:[0-9]{2},[0-9]{3}//
        s/^[[:space:]]*//
    ' > "$output_text"
    
    echo "Subtitles extracted to: $output_text"
end

# audioconv: convert audio files/folders to another format (audioconv --help)
function audioconv --description 'Convert audio files/folders to another format with ffmpeg'
    argparse h/help 'f/format=' 'q/quality=' 'o/outdir=' -- $argv
    or return 1

    if set -q _flag_help; or test (count $argv) -eq 0
        echo "Usage: audioconv [-f FORMAT] [-q QUALITY] [-o OUTDIR] FILE_OR_DIR..."
        echo
        echo "  -f, --format   mp3 (default), m4a, opus, ogg, flac, wav"
        echo "  -q, --quality  mp3: VBR level 0-9, lower = better (default 2, ~190k; 6 is fine for speech)"
        echo "                 m4a/opus: bitrate in kbps (default 192 / 128)"
        echo "                 ogg: 0-10, higher = better (default 6)"
        echo "  -o, --outdir   write output here, keeping folder structure (default: next to originals)"
        echo
        echo "Folders are searched recursively. Originals are never modified or deleted."
        echo "Files already in the target format, or already converted, are skipped."
        echo
        echo "Examples:"
        echo "  audioconv song.opus"
        echo "  audioconv -o ~/Music-mp3 ~/Music"
        echo "  audioconv -f flac -o ~/out *.wav"
        return 0
    end

    set -l fmt mp3
    set -q _flag_format; and set fmt (string lower -- $_flag_format)
    set -l q $_flag_quality

    switch $fmt
        case mp3
            set -q q[1]; or set q 2
            set codec -c:a libmp3lame -q:a $q -id3v2_version 3
        case m4a aac
            set fmt m4a
            set -q q[1]; or set q 192
            set codec -c:a aac -b:a {$q}k
        case opus
            set -q q[1]; or set q 128
            set codec -c:a libopus -b:a {$q}k
        case ogg
            set -q q[1]; or set q 6
            set codec -c:a libvorbis -q:a $q
        case flac
            set codec -c:a flac
        case wav
            set codec -c:a pcm_s16le
        case '*'
            echo "audioconv: unsupported format '$fmt' (use mp3, m4a, opus, ogg, flac, wav)" >&2
            return 1
    end

    set -l audio_exts mp3 m4a aac opus ogg oga flac wav wma webm mka mp4 aif aiff alac ape wv
    set -l n_ok 0
    set -l n_skip 0
    set -l n_fail 0

    for arg in $argv
        # Build a list of source files, plus the base folder used to keep relative paths.
        set -l files
        set -l base
        if test -d $arg
            set base (string trim -r -c / -- $arg)
            test -z "$base"; and set base /
            set files (find $arg -type f -print0 | string split0)
        else if test -f $arg
            set base (path dirname -- $arg)
            set files $arg
        else
            echo "audioconv: not found: $arg" >&2
            set n_fail (math $n_fail + 1)
            continue
        end

        for src in $files
            set -l ext (string lower -- (path extension -- $src | string sub -s 2))
            contains -- $ext $audio_exts; or continue
            if test "$ext" = $fmt
                set n_skip (math $n_skip + 1)
                continue
            end

            set -l out
            if set -q _flag_outdir
                set -l rel (string replace -- "$base/" '' $src)
                set out $_flag_outdir/(path change-extension $fmt -- $rel)
            else
                set out (path change-extension $fmt -- $src)
            end

            if test -e $out
                set n_skip (math $n_skip + 1)
                continue
            end

            mkdir -p (path dirname -- $out)
            echo "→ $src"
            set -l dur (ffprobe -v error -show_entries format=duration -of csv=p=0 -- $src)
            ffmpeg -nostdin -hide_banner -loglevel error -nostats -progress pipe:1 \
                -i $src -vn -map_metadata 0 $codec $out | __audioconv_progress $dur
            if test $pipestatus[1] -eq 0
                set n_ok (math $n_ok + 1)
            else
                rm -f -- $out
                echo "  ✗ failed: $src" >&2
                set n_fail (math $n_fail + 1)
            end
        end
    end

    echo "Done: $n_ok converted, $n_skip skipped, $n_fail failed."
    test $n_fail -eq 0
end

# Reads ffmpeg's -progress output and draws a one-line progress display.
function __audioconv_progress --argument-names dur
    set -l has_dur (string match -qr '^[0-9.]+$' -- $dur; and test "$dur" != 0; and echo 1)
    set -l us 0
    set -l speed
    while read -l line
        switch $line
            case 'out_time_us=*'
                set -l v (string replace out_time_us= '' -- $line)
                string match -qr '^[0-9]+$' -- $v; and set us $v
            case 'speed=*'
                set speed (string replace speed= '' -- $line | string trim)
            case 'progress=*'
                test "$line" = progress=end; and test -n "$has_dur"; and set us (math "$dur * 1000000")
                set -l pos (__audioconv_hms (math "$us / 1000000"))
                if test -n "$has_dur"
                    set -l pct (math "min(100, floor($us / 10000 / $dur))")
                    printf '\r  %3d%%  %s / %s  %s   ' $pct $pos (__audioconv_hms $dur) $speed
                else
                    printf '\r  %s  %s   ' $pos $speed
                end
        end
    end
    printf '\n'
end

function __audioconv_hms --argument-names secs
    set -l s (math "floor($secs)")
    printf '%02d:%02d:%02d' (math "floor($s / 3600)") (math "floor($s % 3600 / 60)") (math "$s % 60")
end

complete -c audioconv -s h -l help -d 'Show help'
complete -c audioconv -s f -l format -x -a 'mp3 m4a opus ogg flac wav' -d 'Output format'
complete -c audioconv -s q -l quality -x -d 'Quality (format-specific)'
complete -c audioconv -s o -l outdir -x -a '(__fish_complete_directories)' -d 'Output folder'
