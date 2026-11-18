{lib, ...}: {
  flake.nixosModules =
    lib.genAttrs' [
      "kerry"
      "abarton"
      "fdjimbouon"
      "kkeskin"
      "ktabay"
      "mzhang"
      "oclarkin"
      "ycatal"
      "zkaminsky"
      "zvachon"
    ] (username:
      lib.nameValuePair (username + "-muncher") ({config, ...}: let
        home = "/home/${username}";
        inherit (config.users.users."${username}") group;
      in {
        disko.devices.disk.muncher-ssd = {
          content.partitions.data.content.content.subvolumes."@uservol-${username}" = {
            mountpoint = home;
            mountOptions = ["compress=zstd" "noatime"];
          };
        };
        disko.devices.disk.muncher-hdd = {
          content.partitions.data.content.content.subvolumes."@uservol-${username}" = {
            mountpoint = "${home}/extra";
            mountOptions = ["compress=zstd" "noatime"];
          };
        };
        systemd.tmpfiles.settings."home-snapshots" = {
          "${home}".d = {
            user = username;
            inherit group;
            mode = "0700";
          };
          "${home}/.cache".v = {
            user = username;
            inherit group;
            mode = "0700";
          };
          "${home}/.snapshots".v = {
            user = "root";
            group = "root";
            mode = "0750";
          };
          "${home}/extra".d = {
            user = username;
            inherit group;
            mode = "0700";
          };
          "${home}/extra/.snapshots".v = {
            user = "root";
            group = "root";
            mode = "0750";
          };
        };
        services.snapper.configs."${username}-extra" = {
          SUBVOLUME = "${home}/extra";
          ALLOW_USERS = [username];
          SYNC_ACL = true;
          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;
          TIMELINE_LIMIT_HOURLY = 24;
          TIMELINE_LIMIT_DAILY = 7;
          TIMELINE_LIMIT_WEEKLY = 4;
          TIMELINE_LIMIT_MONTHLY = 6;
          TIMELINE_LIMIT_QUARTERLY = 0;
          TIMELINE_LIMIT_YEARLY = 0;
          NUMBER_CLEANUP = true;
          NUMBER_LIMIT = 20;
          NUMBER_LIMIT_IMPORTANT = 10;
        };
        services.snapper.configs."${username}-home" = {
          SUBVOLUME = home;
          ALLOW_USERS = [username];
          SYNC_ACL = true;
          TIMELINE_CREATE = true;
          TIMELINE_CLEANUP = true;
          TIMELINE_LIMIT_HOURLY = 24;
          TIMELINE_LIMIT_DAILY = 7;
          TIMELINE_LIMIT_WEEKLY = 4;
          TIMELINE_LIMIT_MONTHLY = 6;
          TIMELINE_LIMIT_QUARTERLY = 0;
          TIMELINE_LIMIT_YEARLY = 0;
          NUMBER_CLEANUP = true;
          NUMBER_LIMIT = 20;
          NUMBER_LIMIT_IMPORTANT = 10;
        };
      }));
}
