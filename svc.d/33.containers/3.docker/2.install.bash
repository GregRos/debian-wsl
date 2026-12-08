# moby-* from the Microsoft repo conflict with docker-ce
apt-get remove -y moby-cli moby-engine moby-buildx moby-compose 2>/dev/null || true
apt-get update
apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

systemctl enable --now docker
usermod -aG docker gr

# drop the old config that pointed the CLI at Docker Desktop over TCP
for user in root gr; do
    user_home="$(eval echo ~$user)"
    rm -f "$user_home/.config/fish/conf.d/10.docker.fish"
done

add-completion docker "docker completion fish"
