{self, ...}: {
  flake.nixosModules.asibahi-scruncher = {
    users.users.asibahi = {
      extraGroups = ["networkmanager" "wheel"];
      uid = self.lib.constants.uids.asibahi;
    };
  };
  deployments.nixosModules.asibahi-scruncher = ["scruncher"];
}
