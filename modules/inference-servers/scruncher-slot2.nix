{moduleWithSystem, ...}: {
  flake.nixosModules.comfyui = moduleWithSystem (
    {self'}: {
      config,
      lib,
      pkgs,
      ...
    }: let
      gpuMinor = 2;
      port = 8188;
      socketPath = "/run/comfyui.sock";
      accessGroup = "comfyui-users";
      extraModelPaths = (pkgs.formats.yaml {}).generate "extra_model_paths.yaml" {
        minimax-h3 = {
          base_path = self'.packages.minimax-h3.outPath;
          diffusion_models = "diffusion_models";
          text_encoders = "text_encoders";
          vae = "vae";
          loras = "loras";
        };
        qwen-image-2_1 = {
          base_path = self'.packages.qwen-image-2_1.outPath;
          diffusion_models = "diffusion_models";
          text_encoders = "text_encoders";
          vae = "vae";
        };
      };
    in {
      services.comfyui = {
        enable = true;
        inherit port;
        extraArgs = ["--extra-model-paths-config=${extraModelPaths}"];
      };
      systemd.services.comfyui = {
        serviceConfig = {
          DeviceAllow = lib.mkForce [
            "/dev/nvidia${toString gpuMinor} rw"
            "/dev/nvidiactl rw"
            "char-nvidia-uvm rw"
          ];
          PrivateNetwork = true;
        };
      };
      users.groups.${accessGroup} = {};
      systemd.sockets.comfyui-proxy = {
        wantedBy = ["sockets.target"];
        listenStreams = [socketPath];
        socketConfig = {
          SocketGroup = accessGroup;
          SocketMode = "0660";
        };
      };
      systemd.services.comfyui-proxy = {
        requires = ["comfyui.service"];
        after = ["comfyui.service"];
        unitConfig.JoinsNamespaceOf = "comfyui.service";
        serviceConfig = {
          ExecStart = "${config.systemd.package}/lib/systemd/systemd-socket-proxyd 127.0.0.1:${toString port}";
          PrivateNetwork = true;
          DynamicUser = true;
        };
      };
    }
  );
  flake.nixosModules.kerry-scruncher.users.users.kerry.extraGroups = [
    "comfyui-users"
  ];
  flake.nixosModules.abarton-scruncher.users.users.abarton.extraGroups = [
    "comfyui-users"
  ];
  flake.nixosModules.zkaminsky-scruncher.users.users.zkaminsky.extraGroups = [
    "comfyui-users"
  ];
  deployments.nixosModules.comfyui = ["scruncher"];
}
