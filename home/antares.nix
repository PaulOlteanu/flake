{pkgs, ...}: {
  home.username = "paul";
  home.homeDirectory = "/home/paul";

  imports = [
    ./modules/k9s
    ./modules/git.nix
    ./modules/cli.nix
    ./modules/niri
    ./modules/waybar
  ];

  modules.git.enable = true;
  modules.git.email = "p.a.olteanu@gmail.com";

  modules.jj.enable = true;
  modules.jj.email = "p.a.olteanu@gmail.com";

  programs.mise.enable = true;
  programs.mise.enableFishIntegration = true;

  home.packages = with pkgs; [
    # oci-cli
    kubectl
    postgresql
    pgcli

    prettier
    typescript-language-server
    svelte-language-server
  ];
}
