sudo apt-get install -y qt6ct
echo "
    set -gx QT_QPA_PLATFORMTHEME qt6ct
" >/home/gr/.config/fish/conf.d/qt_platform_theme.fish
