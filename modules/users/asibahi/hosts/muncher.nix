{self, ...}: {
  flake.nixosModules.asibahi-muncher = {
    users.users."asibahi" = {
      uid = self.lib.constants.uids.asibahi;
      extraGroups = ["networkmanager" "wheel"];
    };
  };
  deployments.nixosModules.asibahi-muncher = ["muncher"];
}
