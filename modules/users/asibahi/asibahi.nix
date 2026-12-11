{
  flake.nixosModules.asibahi = {
    config,
    pkgs,
    ...
  }: {
    users.users."asibahi" = {
      isNormalUser = true;
      description = "Ahmad Sibahi";
    };
  };
  deployments.nixosModules.asibahi = [
    "asibahi-muncher"
    "asibahi-scruncher"
  ];
}
