{pkgs, ...}: {
  home.username = "paul";
  home.homeDirectory = "/home/paul";

  imports = [
    ./modules/k9s
    ./modules/git.nix
    ./modules/cli.nix
  ];

  modules.git.enable = true;
  modules.git.email = "p.a.olteanu@gmail.com";

  programs.fish.shellInit = ''
    fish_add_path /home/paul/bin
    fish_add_path /home/paul/.cargo/bin
    fish_add_path /home/paul/.local/bin
    fish_add_path /home/paul/.local/share/coursier/bin
    fish_add_path /home/paul/.krew/bin
    fish_add_path /home/paul/go/bin
    fish_add_path /home/paul/.yarn/bin
    fish_add_path /usr/local/cuda-12.6/bin/

    mise activate fish | source
  '';

  programs.git.lfs.enable = true;

  home.packages = with pkgs; [
    oci-cli
    kubectl

    uv
    pyright

    typescript-language-server
    prettier

    ktlint

    # protobuf_25
  ];
}
