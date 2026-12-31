{ inputs, pkgs, ... }:

{
  imports = [ inputs.nixos-wsl.nixosModules.default ];

  wsl.enable = true;
  wsl.defaultUser = "nixos";

  nixpkgs.hostPlatform = "x86_64-linux";
  nixpkgs.config.allowUnfree = true;

  networking.hostName = "nix-wsl";
  time.timeZone = "Australia/Melbourne";

  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;

      extra-substituters = [ "https://devenv.cachix.org" ];
      extra-trusted-public-keys = [ "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw=" ];
    };

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
  };

  programs.zsh = {
    enable = true;
    shellAliases = {
      rebuild = "nixos-rebuild switch --sudo --flake ~/dotfiles#wsl";
      update = "nix flake update --flake ~/dotfiles && rebuild";
      wt-update = "winget.exe upgrade --id Microsoft.WindowsTerminal --exact --source winget";
      sync = "git -C ~/dotfiles pull --rebase && git -C ~/dotfiles push";
    };
  };
  users.users.nixos.shell = pkgs.zsh;

  programs.ssh = {
    startAgent = true;
    extraConfig = "AddKeysToAgent yes";
  };

  programs.nix-ld.enable = true;

  environment.systemPackages = with pkgs; [
    git
    curl
    wget
  ];

  system.stateVersion = "27.05";
}
