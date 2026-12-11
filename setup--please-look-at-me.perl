


sudo pacman -S etckeeper
sudo etckeeper init
sudo etckeeper commit "initial"

sudo git -C /etc log -p makepkg.conf
or
sudo etckeeper vcs log -p makepkg.conf
