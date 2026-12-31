{ inputs, pkgs, ... }:

{
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "robbyrussell";
      plugins = [ "git" "sudo" ];
    };

    initContent = ''eval "$(devenv hook zsh)"'';

    shellAliases = {
      v = "nvim";
      ll = "ls -la";
    };
  };

  programs.git = {
    enable = true;
    settings.user = {
      name = "Daniel Arnould";
      email = "126921824+ItsOzek@users.noreply.github.com";
    };
  };

  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    plugins = [ pkgs.vimPlugins.kanagawa-nvim ];
    initLua = builtins.readFile ./nvim/init.lua;
  };

  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    flavors.kanagawa-dragon = ./yazi/kanagawa-dragon.yazi;
    theme.flavor.dark = "kanagawa-dragon";
  };

  programs.direnv = {
    enable = true;
    enableZshIntegration = false;
  };

  home.packages = [ inputs.devenv.packages.${pkgs.stdenv.hostPlatform.system}.default ];

  home.stateVersion = "27.05";
}
