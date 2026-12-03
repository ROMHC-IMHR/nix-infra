{
  perSystem = {pkgs, ...}: {
    packages.qwen-image-2_1 = pkgs.fetchFromHuggingFace {
      name = "qwen-image-2.1";
      repoId = "Comfy-Org/Qwen-Image-2.1";
      rev = "aacf31a6d48e707f352ecba714cee0680da3479b";
      backend = "lfs";
      nonConeMode = true;
      sparseCheckout = [
        "diffusion_models/qwen_image_2.1_bf16.safetensors"
        "diffusion_models/qwen_image_2.1_turbo_bf16.safetensors"
        "text_encoders/qwen3vl_8b_bf16.safetensors"
        "vae/qwen_image_2.1_vae_bf16.safetensors"
      ];
      hash = "sha256-mQgWCJyogHefhuQNWzDzoDBUuErknoxjXO0dEbkwZoU=";
    };
  };
}
