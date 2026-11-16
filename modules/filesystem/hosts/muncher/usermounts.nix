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
        user = config.users.users."${username}";
      in {
        disko.devices.disk.muncher-ssd = {
          content.partitions.data.content.content.subvolumes."@uservol-${user.name}" = {
            mountpoint = user.home;
            mountOptions = ["compress=zstd" "noatime"];
          };
        };
        disko.devices.disk.muncher-hdd = {
          content.partitions.data.content.content.subvolumes."@uservol-${user.name}" = {
            mountpoint = "${user.home}/extra";
            mountOptions = ["compress=zstd" "noatime"];
          };
        };
        systemd.tmpfiles.settings."home-snapshots" = {
          "${user.home}".d = {
            user = user.name;
            group = user.group;
            mode = "0700";
          };
          "${user.home}/.cache".v = {
            user = user.name;
            group = user.group;
            mode = "0700";
          };
          "${user.home}/.snapshots".v = {
            user = "root";
            group = "root";
            mode = "0750";
          };
          "${user.home}/extra".d = {
            user = user.name;
            group = user.group;
            mode = "0700";
          };
          "${user.home}/extra/.snapshots".v = {
            user = "root";
            group = "root";
            mode = "0750";
          };
        };
        services.snapper.configs."${user.name}-extra" = {
          SUBVOLUME = "${user.home}/extra";
          ALLOW_USERS = [user.name];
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
        services.snapper.configs."${user.name}-home" = {
          SUBVOLUME = user.home;
          ALLOW_USERS = [user.name];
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
