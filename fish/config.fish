# THE ECLIPSE — Fish. Installed as ~/.config/fish/conf.d/the-eclipse.fish
# so your own config.fish is left alone.
fish_add_path -g ~/.local/bin

status is-interactive; or return

set -g fish_greeting

function fish_prompt
    set -l last $status
    set_color $__eclipse_accent
    echo -n (prompt_pwd)
    set_color $__eclipse_muted
    echo -n (fish_git_prompt ' %s')
    if test $last -ne 0
        set_color $__eclipse_accent
        echo -n " ✗ $last"
    end
    set_color $__eclipse_accent
    echo -n ' ❯ '
    set_color normal
end

function fish_right_prompt
    if test "$CMD_DURATION" -gt 3000
        set_color $__eclipse_muted
        echo -n (math -s1 $CMD_DURATION / 1000)s
        set_color normal
    end
end

# SYSTEM
function update --description 'Full system upgrade'
    sudo pacman -Syu
end
function orphans --description 'List packages nothing depends on'
    pacman -Qtdq
end

# NAVIGATION AND FILES
abbr -a .. 'cd ..'
abbr -a ... 'cd ../..'
function mkcd --description 'Make a directory and enter it'
    mkdir -p -- $argv[1]; and cd -- $argv[1]
end
function ll --description 'Long listing'
    ls -lh --group-directories-first --color=auto $argv
end
function la --description 'Long listing with hidden files'
    ls -lAh --group-directories-first --color=auto $argv
end

function ff --description 'System information'
    fastfetch $argv
end
