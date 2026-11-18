{inputs, ...}: {
  flake.nixosModules.filesystem = {config, ...}: {
    imports = [inputs.disko.nixosModules.disko];
  };
  deployments.nixosModules.filesystem = [
    "muncher"
    "scruncher"
  ];
}
