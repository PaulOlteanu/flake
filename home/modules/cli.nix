{pkgs, ...}: {
  imports = [
    ./starship.nix
    ./jj.nix
    ./helix.nix
  ];

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    config.global.load_dotenv = true;
  };

  # TODO: Configure through home manager
  programs.neovim = {
    enable = true;
    withRuby = false;
    withPython3 = false;
  };

  programs.ruff = {
    enable = true;
    settings = {};
  };

  # TODO: Figure out theming
  programs.fish.enable = true;

  programs.bat.enable = true;
  programs.bat.config.theme = "TwoDark";

  programs.eza.enable = true;
  programs.fd.enable = true;
  programs.ripgrep.enable = true;
  programs.jq.enable = true;
  programs.zoxide.enable = true;
  programs.difftastic.enable = true;
  programs.tealdeer.enable = true;
  programs.bottom.enable = true;

  programs.mergiraf.enable = true;
  programs.mergiraf.enableGitIntegration = true;
  programs.mergiraf.enableJujutsuIntegration = true;

  programs.yazi.enable = true;
  programs.yazi.shellWrapperName = "y";

  programs.fzf = {
    enable = true;
    enableFishIntegration = false;
    enableBashIntegration = false;
    enableZshIntegration = false;
  };

  programs.atuin = {
    enable = true;
    flags = ["--disable-up-arrow"];
    settings = {
      enter_accept = false;
      smart_sort = true;
      exit_mode = "return-query";
    };
  };

  home.packages = [
    (pkgs.python3Packages.callPackage ../../packages/shyaml.nix {})
    pkgs.flamegraph
    (pkgs.callPackage ../../packages/trim-generations {})

    pkgs.procs
    pkgs.dust
    pkgs.nil
    pkgs.alejandra
    pkgs.taplo
  ];

  home.sessionVariables = {
    EDITOR = "hx";
  };
}
