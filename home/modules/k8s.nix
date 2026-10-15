{pkgs, ...}: let
  helm-with-plugins = pkgs.wrapHelm pkgs.kubernetes-helm {
    plugins = [
      pkgs.kubernetes-helmPlugins.helm-diff
    ];
  };

  helmfile-with-plugins = pkgs.helmfile-wrapped.override {
    inherit (helm-with-plugins) pluginsDir;
  };
in {
  home.packages = [
    pkgs.kubectl
    pkgs.kubectx
    helm-with-plugins
    helmfile-with-plugins
  ];
}
