# Fonts installed "just for me" in Windows. They live in the user's profile, so
# the path is looked up here instead of being fixed in fonts.system.conf.
font_dir="$("$GR_ROOT/cmds/win-user-home")/AppData/Local/Microsoft/Windows/Fonts"
conf_dir=$GR_HOME/.config/fontconfig/conf.d

sudo -u gr mkdir -p "$conf_dir"
sudo -u gr tee "$conf_dir/10-windows-user-fonts.conf" >/dev/null <<EOF
<?xml version="1.0"?>
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
<fontconfig>
    <dir>$font_dir</dir>
</fontconfig>
EOF
sudo -u gr -H fc-cache
