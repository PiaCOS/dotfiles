# Setup niri

Installe niri et le minimum autour (Xwayland, portal pour le partage d'écran, wallpaper, lock, idle, launcher) :

```sh
sudo pacman -S --needed niri xwayland-satellite xdg-desktop-portal-gnome swaybg swaylock swayidle fuzzel waybar
```

Depuis une session **i3**, dumpe ton clavier actuel (be + caps→ctrl + remaps xmodmap) pour que niri le reprenne :

```sh
xkbcomp -xkb "$DISPLAY" ~/Dev/dotfiles/niri/keymap.xkb
```

Symlink la config :

```sh
ln -sfn ~/Dev/dotfiles/niri ~/.config/niri
```

Symlink la config de fuzzel (launcher, thème sombre semi-transparent) :

```sh
ln -sfn ~/Dev/dotfiles/fuzzel ~/.config/fuzzel
```

Symlink la config de waybar (barre façon i3bar, mêmes scripts que i3blocks) :

```sh
ln -sfn ~/Dev/dotfiles/waybar ~/.config/waybar
```

Vérifie que la config est valide :

```sh
niri validate
```

Déconnecte-toi et choisis `niri` dans ly (pour revenir en arrière, choisis `i3`), ou depuis un TTY :

```sh
niri-session
```

Une fois dedans, `Mod+F1` affiche tous les raccourcis.

Liste les écrans si tu veux en configurer un (bloc `output` dans `config.kdl`) :

```sh
niri msg outputs
```

Remove keyboard name display on lock
```sh
ln -sfn ~/Dev/dotfiles/swaylock ~/.config/swaylock
```
