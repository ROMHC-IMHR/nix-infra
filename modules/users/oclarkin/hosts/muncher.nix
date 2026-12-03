{self, ...}: {
  flake.nixosModules.oclarkin-muncher = {
    config,
    pkgs,
    ...
  }: {
    users.users.oclarkin = {
      isNormalUser = true;
      description = "Owen Clarkin";
      uid = self.lib.constants.uids.oclarkin;
      extraGroups = ["networkmanager" "wheel"];
    };
  };
  deployments.nixosModules.oclarkin-muncher = ["muncher"];
}
