ui_font="Segoe UI"

echo.info GTK font
# settings.ini covers X11 apps, gsettings covers Wayland ones
for v in 3.0 4.0; do
    sudo -u gr mkdir -p "$GR_HOME/.config/gtk-$v"
    sudo -u gr cp -f ./config/gtk-settings.ini "$GR_HOME/.config/gtk-$v/settings.ini"
done
sudo -u gr -H dbus-run-session gsettings set org.gnome.desktop.interface font-name "$ui_font 11"
sudo -u gr -H dbus-run-session gsettings set org.gnome.desktop.interface document-font-name "$ui_font 11"

echo.info Qt 6 font
qt_conf=$GR_HOME/.config/qt6ct/qt6ct.conf
if grep -q '^general=' "$qt_conf" 2>/dev/null; then
    sudo -u gr sed -i "s/^general=\"[^,]*,/general=\"$ui_font,/; /^general=/s/,Book\"/,Regular\"/" "$qt_conf"
else
    sudo -u gr mkdir -p "$(dirname "$qt_conf")"
    printf '\n[Fonts]\ngeneral="%s,14,-1,5,400,0,0,0,0,0,0,0,0,0,0,1,Regular"\n' "$ui_font" | sudo -u gr tee -a "$qt_conf" >/dev/null
fi
