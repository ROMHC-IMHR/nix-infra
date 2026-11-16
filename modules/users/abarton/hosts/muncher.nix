{self, ...}: {
  flake.nixosModules.abarton-muncher = {
    users.users."abarton" = {
      uid = self.lib.constants.uids.abarton;
      extraGroups = ["networkmanager" "wheel"];
    };
  };
  deployments.nixosModules.abarton-muncher = ["muncher"];
}
