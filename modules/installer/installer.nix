{inputs, ...}: {
  flake.nixosModules.installer = {
    modulesPath,
    pkgs,
    ...
  }: {
    imports = ["${modulesPath}/installer/cd-dvd/installation-cd-minimal.nix"];
    environment.systemPackages = [
      inputs.disko.packages.${pkgs.stdenv.hostPlatform.system}.disko
      pkgs.git
    ];
  };
  deployments.nixosModules.installer = [
    "scruncher-installer"
  ];
}
