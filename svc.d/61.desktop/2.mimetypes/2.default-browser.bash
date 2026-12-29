echo.section Making wslview the default browser
apt-get install -y --no-install-recommends xdg-utils

# Links open in the Windows default browser. HTML files are left alone on purpose.
install -D -m 644 ./config/wslview.desktop /usr/local/share/applications/wslview.desktop
sudo -u gr -H xdg-mime default wslview.desktop x-scheme-handler/http x-scheme-handler/https

# Chrome registers itself with a higher priority, so wslview has to be set explicitly.
update-alternatives --install /usr/bin/x-www-browser x-www-browser "$GR_ROOT/cmds/wslview" 50
update-alternatives --set x-www-browser "$GR_ROOT/cmds/wslview"
