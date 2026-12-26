apt-get install -y --no-install-recommends imagemagick libx11-6

# WSLg finds a window's icon by matching its class to a .desktop file name, case
# sensitively. GitKraken uses two spellings, neither matching its own file.
mkdir -p /usr/local/share/applications
cp -f ./config/applications/*.desktop /usr/local/share/applications/

# Obsidian's class can never match, so its icon is set on the window instead.
install -m 755 ./config/obsidian /usr/local/bin/obsidian

# WSLg can't read SVG icons, and Dolphin's is one.
install -D -m 644 ./config/system-file-manager.png /usr/share/icons/hicolor/96x96/apps/system-file-manager.png
