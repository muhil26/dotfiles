function syncdots
    cd ~/dotfiles
    git add .
    git commit -m "Update dotfiles: "(date +%Y-%m-%d)
    git push
    cd -
end
