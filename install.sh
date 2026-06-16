// Google Chrome
sudo dnf install -y fedora-workstation-repositories
sudo dnf config-manager setopt google-chrome.enabled=1
sudo dnf install -y google-chrome-stable

// fastfetch
sudo dnf install -y fastfetch

// Git 
sudo dnf install -y git
// fish 

sudo dnf config-manager addrepo \
  --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
  
  
sudo dnf install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker

sudo usermod -aG docker $USER

sudo mkdir -p /etc/systemd/system/docker.service.d && 
printf '[Service]\nEnvironment="HTTP_PROXY=http://127.0.0.1:2080"\nEnvironment="HTTPS_PROXY=http://127.0.0.1:2080"\nEnvironment="NO_PROXY=localhost,127.0.0.1,::1"\n' | 
sudo tee /etc/systemd/system/docker.service.d/http-proxy.conf > /dev/null && 
sudo systemctl daemon-reload && 
sudo systemctl restart docker


sudo dnf install util-linux-user

sudo dnf install -y fish
chsh -s /usr/bin/fish
curl https://raw.githubusercontent.com/oh-my-fish/oh-my-fish/master/bin/install | fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
fisher install pure-fish/pure
fisher install jorgebucaran/nvm.fish

nvm install 24
curl -LsSf https://astral.sh/uv/install.sh | sh

// bun
curl -fsSL https://bun.sh/install | bash
echo "# Add Bun to PATH if installed          
     python3
     if test -d $HOME/.bun/bin
         set -gx PATH $HOME/.bun/bin $PATH
     end
     " >> ~/.config/fish/config.fish
bun completions > ~/.config/fish/completions/bun.fish

// Python
sudo dnf install -y python3 python3-pip

// VsCode

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc

// ИЛИ
curl -x http://127.0.0.1:2080 -O https://packages.microsoft.com/keys/microsoft.asc
sudo rpm --import microsoft.asc

echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null

dnf check-update
sudo dnf install code # or code-insiders


sudo dnf install make

// K6
sudo dnf install https://dl.k6.io/rpm/repo.rpm
sudo dnf install k6

