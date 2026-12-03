{self, ...}: {
  flake.nixosModules.abarton-scruncher = {
    users.users.abarton = {
      extraGroups = ["networkmanager" "wheel"];
      uid = self.lib.constants.uids.abarton;
    };
  };
  deployments.nixosModules.abarton-scruncher = ["scruncher"];
}
