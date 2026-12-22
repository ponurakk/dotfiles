if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Set Vars
set -gx BUN_INSTALL "$HOME/.bun"
set -gx ANDROID_HOME /opt/android-sdk
set -gx ANDROID_SDK_ROOT /opt/android-sdk
set -gx EDITOR nvim
set -gx JAVA_HOME /usr/lib/jvm/java-21-openjdk/
set -gx BROWSER firefox-developer-edition
set -gx PNPM_HOME "$HOME/.local/share/pnpm"
set -gx NDK_HOME "$ANDROID_HOME/ndk/26.1.10909125"
set -gx QT_QPA_PLATFORMTHEME qt6ct
set -gx PICO_SDK_PATH /usr/share/pico-sdk
set -gx WINEPREFIX "/home/ponurakk/.wine"
set -gx TAPLO_CONFIG "$HOME/.config/taplo.toml"

# Use bat as default pager for man
set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
set -gx MANROFFOPT -c

# Set path
set -gx PATH "$HOME/.local/bin:$PATH"
set -gx PATH "$HOME/.cargo/bin:$PATH"
set -gx PATH "$BUN_INSTALL/bin:$PATH"
set -gx PATH "$HOME/go/bin:$PATH"
# kurwa
set -gx PATH "$HOME/.local/share/gem/ruby/3.4.0/bin:$PATH"
set -gx PATH "$HOME/.config/composer/vendor/bin:$PATH"

set -gx PATH "$PATH:$ANDROID_HOME/tools"
set -gx PATH "$PATH:$ANDROID_HOME/tools/bin"
set -gx PATH "$PATH:$ANDROID_HOME/platform-tools"
set -gx PATH "$PATH:$ANDROID_HOME/cmdline-tools/latest/bin"
set -gx PATH "/opt/flutter/bin:$PATH"
set -gx PATH "$PATH:$PNPM_HOME"
set -gx PATH "$PATH:$HOME/Applications/bin"
set -gx PATH "$PATH:$JAVA_HOME/bin"
set -gx PATH "$PATH:$HOME/Applications/kaitai-struct-compiler-0.11/bin"
set -gx PATH "/usr/lib/qt6/bin:$PATH"
set -gx PATH "$HOME/.laravel/bin:$PATH"


# Init starship
starship init fish | source

# Remove greeting
set -g fish_greeting

# Aliases
alias ll="ls -lh"
alias la="ls -A"
# alias bat="batcat"
alias cat="bat -p"
alias c="clear -x"
alias fuck='sudo $(fc -ln -1)'
alias ec="$EDITOR $HOME/.zshrc" # edit .zshrc
alias sc="source $HOME/.config/fish/config.fish" # reload fish configuration
# alias hx="$HOME/Applications/helix-22.12-x86_64.AppImage"
# alias intelij="$HOME/Applications/ideaIC-2021.3/idea-IC-213.5744.223/bin/idea.sh"
alias ccl="cargo clean"
alias i3c="cd $HOME/.config/i3 && $EDITOR config"
alias rs="rsync $1"
alias lk="lemmeknow $1"
alias rr="ranger"
alias ff="fastfetch"
alias yt-dwnl="yt-dlp --extract-audio --audio-format mp3 -o '%(playlist_autonumber)s - %(title)s.%(ext)s' $1"
alias yt-lrc="yt-dlp --write-subs --sub-langs en --skip-download $1"
alias y="yazi"

## Video
alias vds="ffmpeg -f pulse -i alsa_output.pci-0000_00_1f.3.analog-stereo.monitor $HOME/Videos/Record/$(date +"%Y-%m-%d-%T").ogg -y"
alias vdv="ffmpeg -f x11grab -video_size 3840x1080 -framerate 60 -i :0.0 -f pulse -i alsa_output.pci-0000_00_1f.3.analog-stereo.monitor -preset ultrafast -crf 18 -pix_fmt yuv420p $HOME/Videos/Record/$(date +"%Y-%m-%d-%T").mkv -y"
alias vd1="ffmpeg -f x11grab -video_size 1920x1080 -framerate 60 -i :0.0+1920,0  -f pulse -i alsa_output.pci-0000_00_1f.3.analog-stereo.monitor -preset ultrafast -crf 18 -pix_fmt yuv420p $HOME/Videos/Record/$(date +"%Y-%m-%d-%T").mkv -y"
alias vd2="ffmpeg -f x11grab -video_size 1920x1080 -framerate 60 -i :0.0 -f pulse -i alsa_output.pci-0000_00_1f.3.analog-stereo.monitor -preset ultrafast -crf 18 -pix_fmt yuv420p $HOME/Videos/Record/$(date +"%Y-%m-%d-%T").mkv -y"

## Colors
alias grep="grep --color=auto"
alias egrep="egrep --color=auto"
alias fgrep="fgrep --color=auto"
alias diff="diff --color"
alias ls="exa --icons --color=auto"
alias ip="ip -color"
alias ping="grc ping"
alias free="grc free -h"
alias netstat="grc netstat"
alias mount="grc mount"
alias lsblk="grc lsblk"
alias df="grc df"
alias du="grc du"
alias tail="grc tail"
alias less="less -R"

## Other
# alias lscmd="compgen $1"
# alias rpc="node $HOME/Scripts/Projects/RPC/app.js"
alias talk="espeak -s 130 -p 1 -a 100 -vpl+f6_test $1"
alias clippy="cargo clippy -- -W clippy::pedantic -W clippy::nursery -W clippy::unwrap_used -W clippy::expect_used -A clippy::missing_errors_doc -A clippy::doc_markdown"
alias anim_wp="xwinwrap -fdt -ni -b -nf -un -ov -g 1920x1080+1920+0 -- mpv --loop --no-audio --really-quiet --no-osd-bar --wid=%WID --hwdec=vaapi $1"

# function gv 
#   ({rustc -V && rustup -V && cargo -V && rust-analyzer --version && cargo clippy -V } && {echo "\nzig v$(zig version)"} && { echo "\nnode $(node -v)" && echo "pnpm v$(pnpm -v)" && echo "npm v$(npm -v)" && echo "yarn v$(yarn -v)" && echo "bun v$(bun -v)"} && { echo && javac --version && java --version } && { echo && go version }) 2> /dev/null
# end

function killp
    port=`fuser $1/tcp 2>/dev/null | awk '{print $NF}'`
    if [[ $port != "" ]]
        then
        kill -9 $port
    else
        echo "Port not found"
    end
end

# html(){ cd /var/www; ls --color=always; }
function cdls
    cd $1
    ls --color=always
end

# execute in nu
function n
    nu -c $argv[1]
end

function medit
    set filename $argv[1]
    set extension $argv[2]
    set new_filename (string split -r . $filename)[1].$extension

    menyoki edit $filename --convert $extension save $new_filename
end

function mp4togif
    set filename $argv[1]
    set fps (test -n "$argv[2]"; and echo $argv[2]; or echo 10)

    if test -z "$filename"
        echo "Usage: mp4togif <file.mp4> [fps]"
        return 1
    end

    set new_filename (string split -r . $filename)[1].gif
    set scale (ffprobe -v error -select_streams v:0 -show_entries stream=width -of csv=p=0 $filename)

    echo -n "🎨 Generating palette... "
    ffmpeg -loglevel quiet -nostats -i $filename -vf "fps=$fps,scale=$scale:-1:flags=lanczos,palettegen" palette.png -y
    echo "Done!"

    echo -n "🎬 Rendering gif magic... "
    ffmpeg -loglevel quiet -nostats -i $filename -i palette.png -lavfi "fps=$fps,scale=$scale:-1:flags=lanczos [x]; [x][1:v] paletteuse" $new_filename -y
    echo "Done!"

    rm -f palette.png
    echo "✅ Output: $new_filename"
end

function mp4towebp
    set filename $argv[1]
    set fps (test -n "$argv[2]"; and echo $argv[2]; or echo 20)

    if test -z "$filename"
        echo "Usage: mp4togif <file.mp4> [fps]"
        return 1
    end

    set new_filename (string split -r . $filename)[1].webp

    echo -n "🎬 Rendering webp magic... "
    ffmpeg -i $filename -loglevel quiet -nostats -vcodec libwebp -filter:v fps=fps=$fps -lossless 0 -compression_level 3 -q:v 70 -loop 1 -preset picture -an -vsync 0 $new_filename -y
    echo "Done!"

    echo "✅ Output: $new_filename"
end

function imgtobase64
    set filename $argv[1]
    set extension (string split -r . $filename)[2]
    echo "data:image/$extension;base64,$(base64 -w 0 $filename)" | xclip -selection clipboard
end

function cover
    chafa "$(printf '%s\n' "$(dirname "$(cmus-remote -Q | sed -n 's/^file //p')")"/*.{jpg,jpeg,png} 2>/dev/null | head -n1)"
end

function optimizegif
    gifsicle -O3 --lossy=35 -o "optimized-$argv[1]" $argv[1]
end
