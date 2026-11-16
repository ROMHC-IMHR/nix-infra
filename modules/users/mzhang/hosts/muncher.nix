{self, ...}: {
  flake.nixosModules.mzhang-muncher = {
    config,
    pkgs,
    ...
  }: {
    users.users."mzhang".uid = self.lib.constants.uids.mzhang;
  };
  deployments.nixosModules.mzhang-muncher = ["muncher"];
}
