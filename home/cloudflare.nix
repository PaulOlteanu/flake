{pkgs, ...}: {
  home.username = "polteanu";
  home.homeDirectory = "/home/polteanu";

  imports = [
    ./modules/k9s
    ./modules/git.nix
    ./modules/cli.nix
  ];

  modules.git.enable = true;
  modules.git.email = "polteanu@cloudflare.com";

  modules.jj.enable = true;
  modules.jj.email = "polteanu@cloudflare.com";

  programs.fish.shellInit = ''
    bind alt-backspace backward-kill-word
    mise activate fish | source
  '';

  home.packages = with pkgs; [
    yaml-language-server
    vscode-json-languageserver
    yamlfmt
  ];
}
