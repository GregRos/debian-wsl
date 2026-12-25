# Debian's own package is stuck on 1.x, so use the official repository
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://syncthing.net/release-key.gpg -o /etc/apt/keyrings/syncthing-archive-keyring.gpg
chmod a+r /etc/apt/keyrings/syncthing-archive-keyring.gpg
echo "deb [signed-by=/etc/apt/keyrings/syncthing-archive-keyring.gpg] https://apt.syncthing.net/ syncthing stable-v2" \
    > /etc/apt/sources.list.d/syncthing.list

apt-get update
apt-get install -y syncthing
