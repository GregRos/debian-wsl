# GUI/API port. The default, 8384, is used by Syncthing on the Windows side.
override_dir=/etc/systemd/system/syncthing@gr.service.d
mkdir -p "$override_dir"
cat > "$override_dir/override.conf" <<EOF
[Service]
Environment=STGUIADDRESS=127.0.0.1:8385
EOF

systemctl enable syncthing@gr.service

# Without systemd running (e.g. before the first restart of WSL), it starts at next boot
if [ -d /run/systemd/system ]; then
    systemctl daemon-reload
    systemctl restart syncthing@gr.service
else
    echo "systemd isn't running; syncthing will start after 'wsl --shutdown'"
fi
