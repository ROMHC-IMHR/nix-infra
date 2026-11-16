{
  flake.nixosModules.muncher = {
    services.fstrim.enable = true;
    boot.initrd.luks.devices = let
      tpm = [
        "tpm2-device=auto"
        "tpm2-measure-pcr=yes"
      ];
    in {
      cryptroot.crypttabExtraOpts = tpm;
      cryptssd.crypttabExtraOpts = tpm;
      crypthdd.crypttabExtraOpts = tpm;
    };
    zramSwap = {
      enable = true;
      priority = 100;
      algorithm = "zstd";
      memoryPercent = 25;
    };
    disko.devices.disk = {
      muncher-boot = {
        type = "disk";
        device = "/dev/disk/by-id/nvme-PC_SN810_NVMe_WDC_1024GB_24034R802828";
        content = {
          type = "gpt";
          partitions = {
            ESP = {
              priority = 1;
              size = "1G";
              type = "EF00";
              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = ["umask=0077"];
              };
            };
            root = {
              size = "100%";
              content = {
                type = "luks";
                name = "cryptroot";
                settings.allowDiscards = true;
                content = {
                  type = "btrfs";
                  extraArgs = ["-f"];
                  subvolumes = {
                    "@" = {
                      mountpoint = "/";
                      mountOptions = ["compress=zstd" "noatime"];
                    };
                    "@var" = {
                      mountpoint = "/var";
                      mountOptions = ["compress=zstd" "noatime"];
                    };
                    "@nix" = {
                      mountpoint = "/nix";
                      mountOptions = ["compress=zstd" "noatime"];
                    };
                  };
                };
              };
            };
          };
        };
      };
      muncher-ssd = {
        type = "disk";
        device = "/dev/disk/by-id/ata-HFS1T9G32FEH-BA10A_KJC8N5261I0408Q1X";
        content = {
          type = "gpt";
          partitions.data = {
            size = "100%";
            content = {
              type = "luks";
              name = "cryptssd";
              settings.allowDiscards = true;
              content = {
                type = "btrfs";
                extraArgs = ["-f"];
                subvolumes."@ssdstore" = {
                  mountpoint = "/mnt/ssdstore";
                  mountOptions = ["compress=zstd" "noatime"];
                };
              };
            };
          };
        };
      };
      muncher-hdd = {
        type = "disk";
        device = "/dev/disk/by-id/ata-ST12000NM002J-2TY133_ZRT19HP4";
        content = {
          type = "gpt";
          partitions.data = {
            size = "100%";
            content = {
              type = "luks";
              name = "crypthdd";
              content = {
                type = "btrfs";
                extraArgs = ["-f"];
                subvolumes."@hddstore" = {
                  mountpoint = "/mnt/hddstore";
                  mountOptions = ["compress=zstd" "noatime"];
                };
              };
            };
          };
        };
      };
    };
  };
}
