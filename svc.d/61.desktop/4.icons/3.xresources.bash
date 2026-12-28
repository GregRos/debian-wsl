cp -rfT ./config/cinnamon-cursor /usr/share/icons/cinnamon-cursor
cp -f ./config/.Xresources "$GR_HOME/.Xresources"
config_dest=$GR_HOME/.config/fish/conf.d/11.xresources.fish
echo "
    set -gx XCURSOR_THEME cinnamon-cursor
    set -gx XCURSOR_SIZE 48
    if set -q DISPLAY; and type -q xrdb
        timeout 2 xrdb -nocpp -merge $GR_HOME/.Xresources 2>/dev/null
    end
    true
" >$config_dest

fish $config_dest
chown gr:gr "$GR_HOME/.Xresources" $config_dest
sudo -u gr -H dbus-run-session gsettings set org.gnome.desktop.interface cursor-theme cinnamon-cursor
sudo -u gr -H dbus-run-session gsettings set org.gnome.desktop.interface cursor-size 48
