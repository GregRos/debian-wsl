apt-get install -y --no-install-recommends x11-xserver-utils

config_dest=$GR_HOME/.config/fish/conf.d/gui_scale.fish
cp -f ./config/gui_scale.fish "$config_dest"
chown gr:gr "$config_dest"
