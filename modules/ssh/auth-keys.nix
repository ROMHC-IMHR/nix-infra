{
  self,
  lib,
  ...
}: {
  flake.nixosModules =
    lib.genAttrs [
      "kerry"
      "abarton"
      "asibahi"
      "chonderich"
      "fdjimbouon"
      "kkeskin"
      "ktabay"
      "ltuominen"
      "mzhang"
      "oclarkin"
      "ycatal"
      "zkaminsky"
      "zvachon"
    ] (user: {
      users.users.${user}.openssh.authorizedKeys.keys = self.lib.constants.userAuthPKs.${user};
    });
}
