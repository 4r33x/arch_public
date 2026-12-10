if status is-interactive
    # Commands to run in interactive sessions can go here
end

starship init fish | source
set -x PATH "$HOME"/.local/share/solana/install/active_release/bin $PATH

# Commands
set fish_color_command E6602C

# Parameters/arguments
set fish_color_param FFCB6B

# Options like --flag
set fish_color_option 9876AA

# Strings (green)
set fish_color_quote 99CC77

# Operators (orange)
set fish_color_operator E6602C

# Redirections > < | (orange)
set fish_color_redirection E6602C

# End characters ; & (orange)
set fish_color_end E6602C

# Keywords like if, for, while (orange)
set fish_color_keyword E6602C

# Errors (red)
set fish_color_error ff0808

# Comments (gray)
set fish_color_comment 808080

# Escape sequences \n \t (red)
set fish_color_escape df3a08

# Autosuggestions (dim gray)
set fish_color_autosuggestion 606060

# Valid paths (green, underlined)
set fish_color_valid_path 99CC77 --underline

# Selection background
set fish_color_selection --background=16B673

# Search match
set fish_color_search_match --background=16B67344

# Pager
set fish_pager_color_prefix FFCB6B
set fish_pager_color_completion d4d4d4
set fish_pager_color_description 808080
set fish_pager_color_selected_background --background=3a3d41
