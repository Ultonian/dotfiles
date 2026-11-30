if status is-interactive
    if command -q nvim; set -gx EDITOR nvim; else; set -gx EDITOR vim; end
    set -gx MANPAGER "sh -c 'col -bx | bat -l man -p'"
    set -gx BAT_THEME "Catppuccin Mocha"
    set -g fish_greeting
    command -q fastfetch; and fastfetch
    # zoxide <= 0.9.8 reads $__fish_data_dir/functions/cd.fish, which fish 4.x no longer ships
    functions -q __zoxide_cd_internal; or functions --copy cd __zoxide_cd_internal
    command -q zoxide; and zoxide init fish | source
    starship init fish | source
    alias ls 'lsd --group-dirs first'
    alias ll 'lsd -l --group-dirs first --git'
    alias la 'lsd -lA --group-dirs first --git'
    alias lt 'lsd --tree --depth 2'
    alias cat 'bat'
    abbr -a g git
    abbr -a lg lazygit
    abbr -a y yazi
end

# LM Studio CLI (lms), only where it is installed
test -d ~/.lmstudio/bin; and set -gx PATH $PATH ~/.lmstudio/bin

# lsi: list a directory, then show image thumbnails in a grid (Kitty graphics)
function lsi --description 'ls plus image thumbnails'
    set -l dir (test -n "$argv[1]"; and echo $argv[1]; or echo .)
    lsd -A $dir
    set -l imgs $dir/*.{png,jpg,jpeg,gif,webp,avif}
    if test (count $imgs) -gt 0
        echo
        timg -pk --grid=4 --title $imgs
    end
end
