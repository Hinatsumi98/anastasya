# Commands to run in interactive sessions can go here
fish_add_path --path $HOME/.local/bin
if status is-interactive

    # Use starship
    function starship_transient_prompt_func
        starship module character
    end
    if test "$TERM" != "linux"
        starship init fish | source
        enable_transience
    end
    
    # Colors
    if test -f ~/.local/state/quickshell/user/generated/terminal/sequences.txt
        cat ~/.local/state/quickshell/user/generated/terminal/sequences.txt
    end

    # Aliases
    # kitty doesn't clear properly so we need to do this weird printing
    alias clear "printf '\033[2J\033[3J\033[1;1H'"
    alias celar "printf '\033[2J\033[3J\033[1;1H'"
    alias claer "printf '\033[2J\033[3J\033[1;1H'"
    alias pamcan pacman
    alias q 'qs -c ii'
    alias xx 'chmod +x'
    alias i 'sudo pacman -S'
    alias s 'pacman -Ss'
    alias update 'yay -Syu --combinedupgrade=false'
    alias upgrade 'sudo pacman -Syu'
    if test "$TERM" != "linux"
        alias ls 'eza --icons'
    end
    if test "$TERM" = "xterm-kitty"
        alias ssh 'kitten ssh'
    end
    # Anastasya Fastfetch (auto-pick working image protocol per terminal)
    function fastfetch --wraps fastfetch
        if test "$TERM" = "xterm-kitty"
            command fastfetch --logo-type kitty-direct $argv
        else if set -q KONSOLE_VERSION
            command fastfetch --logo-type kitty $argv
        else
            command fastfetch --logo-type sixel $argv
        end
    end
    alias fetch fastfetch

    function fish_greeting
        if command -q fastfetch; and test "$TERM" != "linux"
            fastfetch
        end
    end

end
