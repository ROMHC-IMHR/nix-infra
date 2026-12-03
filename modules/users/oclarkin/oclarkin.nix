{
  flake.nixosModules.oclarkin.users.users.oclarkin = {
    isNormalUser = true;
    description = "Owen Clarkin";
  };
  deployments.nixosModules.oclarkin = [
    "oclarkin-muncher"
    "oclarkin-scruncher"
  ];
}
