{lib, ...}: {
  flake = {
    nixosModules =
      lib.genAttrs [
        "scruncher"
        "muncher"
      ] (host: {config, ...}: let
        asibahi = config.users.users.asibahi;
      in {
        sops.secrets.hfToken = {
          path = "${asibahi.home}/.cache/huggingface/token";
          sopsFile = ./secrets/${host}/token;
          format = "binary";
          owner = "asibahi";
          mode = "0400";
        };
      });
    homeModules.huggingface = {pkgs, ...}: {
      home.packages = [pkgs.python3Packages.huggingface-hub];
    };
  };
  deployments.homeModules.huggingface = ["asibahi-scruncher"];
}
