{
  pkgs,
  lib,
  ...
}:
{
  nixpkgs.config.allowUnfreePredicate =
    pkg:
    builtins.elem (lib.getName pkg) [
      "cccl"
      "cuda_cccl"
      "cuda_crt"
      "cuda_cudart"
      "cuda_nvcc"
      "cuda_nvml_dev"
      "cuda_nvrtc"
      "libcublas"
      "libnvvm"
      "nvidia-kernel-modules"
      "nvidia-settings"
      "nvidia-x11"
    ];

  services.ollama = {
    enable = true;

    package = pkgs.ollama-cuda;
    environmentVariables.OLLAMA_THREADS = "12";
    host = "0.0.0.0";
    loadModels = [
      "gpt-oss:20b"
      "qwen3-coder:30b-a3b-q4_K_M"
      "qwen3-vl:30b"
      "qwen3.5:27b"
    ];
    syncModels = true;
  };
}
