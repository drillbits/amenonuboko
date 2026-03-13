# amenonuboko

Personal setup toolkit for development environments.

## 🪄 Initial Setup (Ubuntu)

These instructions will help you set up a reproducible development environment on a fresh Ubuntu installation using Nix
and this repository.

1. Install minimal dependencies

Before installing Nix, make sure git and curl are available:

```bash
sudo apt update
sudo apt install -y git curl
```

2. Clone this repository

Since this is a public repository, no SSH key setup is required at this stage:

```bash
git clone https://github.com/drillbits/amenonuboko.git
cd amenonuboko
```

3. Initialize Nix

Run the init.sh script to install Nix if necessary and ensure it’s available in the current shell session:

```bash
bash init.sh
```

💡 init.sh does nothing if Nix is already installed.
If Nix is not installed, it will automatically install it using the Determinate Nix Installer
and source the required profile script.

4. Run Home Manager

Apply the environment configuration defined in this repository:

```bash
nix run nixpkgs#home-manager -- switch --flake ".#$(whoami)"
```

This will install and configure all necessary tools (e.g., VS Code, fonts, shell settings, etc.) declared in the flake.
