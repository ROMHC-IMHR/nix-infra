{self, ...}: {
  flake.nixosModules.oclarkin-scruncher = {
    users.users.oclarkin = {
      extraGroups = ["networkmanager" "wheel"];
      uid = self.lib.constants.uids.oclarkin;
    };
  };
  deployments.nixosModules.oclarkin-scruncher = ["scruncher"];
}
