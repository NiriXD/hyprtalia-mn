set -g fish_greeting ""

# --- Monochrome Syntax Highlighting ---
set -g fish_color_normal d0d0d0          # Light gray default text
set -g fish_color_command ffffff --bold  # Stark white for valid commands
set -g fish_color_param a8a8a8           # Medium gray for parameters/flags
set -g fish_color_quote e0e0e0           # Off-white for strings
set -g fish_color_error 767676 --underline # Underlined dim gray for typos
set -g fish_color_autosuggestion 585858  # Subtle dark gray for ghost text
set -g fish_color_operator ffffff        # Bright white for pipes/redirects
set -g fish_color_comment 4e4e4e         # Faded gray for comments

# --- Clean Minimal Aliases (No cluttered icons) ---
alias ls="eza --group-directories-first"
alias ll="eza -la --group-directories-first"
alias tree="eza --tree"
alias cat="bat --theme=Monokai\ Extended\ Origin --style=plain"
alias grep="rg"
alias find="fd"

# --- Config Shortcuts ---
alias hyprconf="nano ~/.config/hypr/hyprland.conf"
alias fishconf="nano ~/.config/fish/config.fish"
alias starconf="nano ~/.config/starship.toml"
alias ffconf="nano ~/.config/fastfetch/config.jsonc"

if status is-interactive
    starship init fish | source
    fastfetch
end
