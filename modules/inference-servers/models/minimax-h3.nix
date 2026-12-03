{
  perSystem = {pkgs, ...}: {
    packages.minimax-h3 = pkgs.fetchFromHuggingFace {
      name = "minimax-h3";
      repoId = "Comfy-Org/MiniMax-H3";
      rev = "4b53a35191437de05370da548e59aeabe2a5a09a";
      backend = "lfs";
      nonConeMode = true;
      sparseCheckout = [
        "diffusion_models/minimax_h3_fl2va_pruned_int8_convrot.safetensors"
        "text_encoders/qwen3vl_32b_minimax_h3_int8_convrot.safetensors"
        "vae/minimax_h3_video_vae_fp16.safetensors"
        "vae/minimax_h3_audio_vae_fp32.safetensors"
        "loras/minimax_h3_fl2v_turbo_4step_v1.0_768p_comfyui_bf16.safetensors"
        "loras/minimax_h3_fl2v_turbo_8step_v1.0_comfyui_bf16.safetensors"
      ];
      hash = "sha256-h+qxO0sjTjLom6HVB5YhOwxy8v6H2Nn6Quc2eFHgJro=";
    };
  };
}
