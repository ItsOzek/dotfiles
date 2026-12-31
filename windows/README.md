# Windows Specific Setup

## Scoop & Packages

Install [Scoop](https://scoop.sh) and install everything listed from `scoop checkup`

```powershell
scoop install git
scoop bucket add extras
scoop bucket add nerd-fonts
scoop install 7zip sudo discord flow-launcher spotify vscode JetBrainsMono-NF helium
```

## Native Windows Dotfiles

Then apply the files from `windows/`:

| File | Location |
|---|---|
| `wsl/.wslconfig` | `%USERPROFILE%` |
| `terminal/settings.json` | `%LOCALAPPDATA%\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState` |
| `flow-launcher/Settings.json` | `%USERPROFILE%\scoop\persist\flow-launcher\UserData\Settings` |
| `flow-launcher/Kanagawa Dragon.xaml` | `%USERPROFILE%\scoop\persist\flow-launcher\UserData\Themes` |
| `accent-colour.reg` | Double-click to import |

Close Windows Terminal before copying its settings, and delete `state.json` from the same folder. Otherwise it hides the NixOS profile.

## NixOS on WSL

Enable WSL then restart:

```powershell
wsl --install --no-distribution
```

Download `nixos.wsl` from the [latest NixOS-WSL release](https://github.com/nix-community/NixOS-WSL/releases/latest), then run this:

```powershell
wsl --install --from-file "$env:USERPROFILE\Downloads\nixos.wsl"
wsl -s NixOS
```

Inside NixOS, create an SSH key and add the public half to GitHub:

```sh
ssh-keygen -t ed25519
cat ~/.ssh/id_ed25519.pub
```

Clone and apply:

```sh
sudo nix-channel --update
nix-shell -p git
git clone git@github.com:ItsOzek/dotfiles.git ~/dotfiles
sudo nixos-rebuild switch --flake ~/dotfiles#wsl \
  --option extra-substituters https://devenv.cachix.org \
  --option extra-trusted-public-keys devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=
```

## Updates

- `scoop update *` to updates all packages installed on windows
- `update` to update and rebuild nixos
- `wt-update` to update Windows terminal
