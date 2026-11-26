{
  flake.nixosModules.muncher = {
    config,
    lib,
    ...
  }: let
    restrictedUsers = [
      "fdjimbouon"
      "ktabay"
      "kkeskin"
      "mzhang"
      "oclarkin"
      "ycatal"
      "zkaminsky"
      "zvachon"
    ];
    uidOf = name: config.users.users.${name}.uid;
    sliceConfig = {
      DevicePolicy = "closed";
      DeviceAllow = [
        "char-pts rw"
        "/dev/nvidiactl rw"
        "/dev/nvidia-uvm rw"
        "/dev/nvidia-uvm-tools rw"
        "/dev/nvidia1 rw"
      ];
      MemoryHigh = "112G";
      MemoryMax = "128G";
      MemorySwapMax = 0;
      TasksMax = 16384;
    };
  in {
    assertions =
      map (name: {
        assertion = uidOf name != null;
        message = "users.users.${name}.uid must be set explicitly; otherwise the slice drop-in becomes user-.slice and applies to every user.";
      })
      restrictedUsers;
    systemd.slices =
      {
        user = {
          overrideStrategy = "asDropin";
          sliceConfig.CPUWeight = 50;
        };
        system = {
          overrideStrategy = "asDropin";
          sliceConfig.MemoryLow = "24G";
        };
        machine = {
          overrideStrategy = "asDropin";
          sliceConfig.MemoryLow = "24G";
        };
      }
      // lib.listToAttrs (map (
          name:
            lib.nameValuePair "user-${toString (uidOf name)}" {
              overrideStrategy = "asDropin";
              inherit sliceConfig;
            }
        )
        restrictedUsers);
  };
}
