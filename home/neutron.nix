{pkgs, ...}: {
  home.username = "paul";
  home.homeDirectory = "/home/paul";

  imports = [
    ./modules/desktop
    ./modules/k9s
    ./modules/k8s.nix

    ./modules/cli.nix
    ./modules/git.nix

    ./modules/embedded.nix

    ./modules/alacritty.nix
    ./modules/wezterm.nix
    ./modules/ghostty.nix

    ./modules/vscode.nix
  ];

  modules.git.enable = true;
  modules.git.email = "p.a.olteanu@gmail.com";

  modules.wezterm.enable = true;
  modules.wezterm.default_prog = "fish";

  modules.desktop.enable = true;

  programs.command-not-found.enable = false;
  # programs.nix-index = {
  #   enable = true;
  #   enableFishIntegration = true;
  # };

  home.packages = with pkgs; [
    nixos-generators
    deploy-rs

    bpftrace
    tcpdump
    sniffnet
    oha

    # awscli2 # TODO: Configure through home manager
    oci-cli

    flyctl
    pulumi-bin
    dive

    inetutils

    # Rust dev stuff
    rustup

    # Python dev stuff
    pyright
    black

    # JS dev stuff
    typescript-language-server
    prettier

    yaml-language-server
    yamlfmt

    pkg-config
    openssl

    # Desktop env stuff
    grim
    slurp
    playerctl
    hyprshot

    spotify
    discord
  ];

  xdg.configFile."yamlfmt/.yamlfmt.yaml".text = ''
    formatter:
      retain_line_breaks_single: true
  '';

  home.sessionVariables = {
    PKG_CONFIG_PATH = "${pkgs.openssl.dev}/lib/pkgconfig";
  };
}
