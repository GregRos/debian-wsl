echo.section Installing Obsidian
install_dir=/tmp/install_obsidian
mkdir -p $install_dir
cd $install_dir
url=$(curl -fsSL https://api.github.com/repos/obsidianmd/obsidian-releases/releases/latest |
    grep -o 'https://[^"]*_amd64\.deb' |
    head -n 1)
wget -O obsidian.deb "$url"
apt-get -y install ./obsidian.deb
