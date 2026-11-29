source /usr/share/cachyos-fish-config/cachyos-config.fish

# Suppress default greeting (override CachyOS fastfetch function)
function fish_greeting
end

# PATH (fish_add_path deduplicates and prepends automatically)
set -gx BUN_INSTALL "$HOME/.bun"
fish_add_path $BUN_INSTALL/bin $HOME/bin $HOME/.npm-global/bin $HOME/.local/bin $HOME/.lmstudio/bin

# Default terminal editor
set -gx EDITOR /usr/bin/nano
set -gx VISUAL $EDITOR

# Attach browser automation tools to the already-running Chrome
# (via chrome://inspect remote debugging + one-time consent popup)
# instead of launching a separate headless instance.
set -gx CHROME_DEVTOOLS_AXI_AUTO_CONNECT 1

# Aliases
if test -f ~/.aliases.fish
    source ~/.aliases.fish
end

zoxide init fish | source


# Added by Antigravity CLI installer
set -gx PATH "/home/jens/.local/bin" $PATH
# >>> rexa-db terminal command >>>
fish_add_path $HOME/.local/bin
# <<< rexa-db terminal command <<<
