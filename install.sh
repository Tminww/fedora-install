// Google Chrome
sudo dnf install -y fedora-workstation-repositories
sudo dnf config-manager setopt google-chrome.enabled=1
sudo dnf install -y google-chrome-stable

// fastfetch
sudo dnf install -y fastfetch

// Git 
sudo dnf install -y git
// fish 
sudo dnf install -y fish
sudo dnf install util-linux-user
chsh -s /usr/bin/fish
curl https://raw.githubusercontent.com/oh-my-fish/oh-my-fish/master/bin/install | fish
omf install bobthefish

// Node npm
sudo dnf install -y nodejs npm  

// bun
curl -fsSL https://bun.sh/install | bash
echo "# Add Bun to PATH if installed          python3
     if test -d $HOME/.bun/bin
         set -gx PATH $HOME/.bun/bin $PATH
     end
     " >> ~/.config/fish/config.fish
bun completions > ~/.config/fish/completions/bun.fish

// Python
sudo dnf install -y python3 python3-pip

// Poetry
curl -sSL https://install.python-poetry.org | python3 -
poetry completions fish > ~/.config/fish/completions/poetry.fish

// VsCode

sudo rpm --import https://packages.microsoft.com/keys/microsoft.asc
echo -e "[code]\nname=Visual Studio Code\nbaseurl=https://packages.microsoft.com/yumrepos/vscode\nenabled=1\nautorefresh=1\ntype=rpm-md\ngpgcheck=1\ngpgkey=https://packages.microsoft.com/keys/microsoft.asc" | sudo tee /etc/yum.repos.d/vscode.repo > /dev/null

dnf check-update
sudo dnf install code # or code-insiders

// Docker
sudo dnf install docker
sudo systemctl start docker
