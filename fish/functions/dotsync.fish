function dotsync --description "commit + push dos dotfiles"
    set -l msg update
    test (count $argv) -gt 0; and set msg "$argv"
    git -C ~/dotfiles add -A
    git -C ~/dotfiles commit -m "$msg"
    git -C ~/dotfiles push
end
