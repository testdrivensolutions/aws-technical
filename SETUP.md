# Local setup

This repository uses [mise](https://mise.jdx.dev) to install the tools it needs. The versions are pinned in [mise.toml](mise.toml). At the moment the only tool is Terraform `1.14.6`, the same version CI uses.

## 1. Install mise

### macOS

With Homebrew:

```sh
brew install mise
```

Or with the install script:

```sh
curl https://mise.run | sh
```

### Linux

With the install script (works on any distribution):

```sh
curl https://mise.run | sh
```

Or with a package manager:

```sh
# Debian / Ubuntu
sudo install -dm 755 /etc/apt/keyrings
curl -fSs https://mise.jdx.dev/gpg-key.pub | sudo tee /etc/apt/keyrings/mise-archive-keyring.asc > /dev/null
echo "deb [signed-by=/etc/apt/keyrings/mise-archive-keyring.asc] https://mise.jdx.dev/deb stable main" | sudo tee /etc/apt/sources.list.d/mise.list
sudo apt update && sudo apt install -y mise

# Fedora / RHEL
sudo dnf copr enable jdxcode/mise
sudo dnf install mise

# Arch
sudo pacman -S mise
```

### Windows

Using PowerShell, with one of:

```powershell
winget install jdx.mise
# or
scoop install mise
# or
choco install mise
```

You can also run mise on Windows inside WSL. In that case, follow the Linux steps.

## 2. Activate mise in your shell

Activation puts the pinned tools on your `PATH` whenever you are inside the repo. Run the line for your shell once, then restart the terminal.

| Shell | Command |
| --- | --- |
| zsh (macOS default) | `echo 'eval "$(mise activate zsh)"' >> ~/.zshrc` |
| bash | `echo 'eval "$(mise activate bash)"' >> ~/.bashrc` |
| fish | `echo 'mise activate fish \| source' >> ~/.config/fish/config.fish` |
| PowerShell | `Add-Content $PROFILE 'mise activate pwsh \| Out-String \| Invoke-Expression'` |

If you installed mise with `curl https://mise.run | sh`, the binary is in `~/.local/bin`. Make sure that folder is on your `PATH`.

Check that mise is installed and set up correctly:

```sh
mise --version
mise doctor
```

## 3. Install the repo's dependencies

From the root of the repository:

```sh
mise trust     # allow mise to use this repo's mise.toml
mise install   # install the tools pinned in mise.toml
```

Check that it worked:

```sh
terraform version   # should print Terraform v1.14.6
```

If your shell isn't activated, you can run a command through mise instead:

```sh
mise exec -- terraform version
```

## 4. Initialise Terraform

You don't need an AWS account. Run Terraform without a backend:

```sh
cd terraform
terraform init -backend=false
terraform validate
```
