{self, ...}: {
  flake.nixosModules.zkaminsky-scruncher = {
    config,
    pkgs,
    ...
  }: {
    users.users."zkaminsky" = {
      isNormalUser = true;
      description = "Zachary Kaminsky";
      uid = self.lib.constants.uids.zkaminsky;
    };
  };
  deployments.nixosModules.zkaminsky-scruncher = ["scruncher"];
}
