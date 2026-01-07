# Run llama.cpp with web UI inside Docker

## Requirements
Install and configure NVIDIA container runtime library:
```
curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey | sudo gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg
curl -s -L https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#' | sudo tee /etc/apt/sources.list.d/nvidia-container-toolkit.list
sudo apt-get update && sudo apt-get install -y nvidia-container-toolkit

sudo nvidia-ctk runtime configure --runtime=docker
sudo systemctl restart docker

```

## Build and run
```
docker build -t llama-cpp-ui .
docker run --rm -it --gpus all -p 8082:8082 -e LLAMA_ARG_HF_REPO=your-hf-repo:quant -v /storage/bin/models:/home/llama/models llama-cpp-ui
```

**Quick start** with a random small model (700 MB):
```
docker run --rm -it --gpus all -p 8082:8082 -e LLAMA_ARG_HF_REPO=LiquidAI/LFM2.5-1.2B-Instruct-GGUF:LFM2.5-1.2B-Instruct-Q4_K_M.gguf -v /storage/bin/models:/home/llama/models llama-cpp-ui
```
Wait for the download to finish, and wait for llama server to start. Then open http://127.0.0.1:8082/ in your browser

## Layer offloading (use RAM instead of VRAM)
Offloading supported. Use `LLAMA_OFFLOAD_LAYERS` env variable. For example:
```
-e LLAMA_OFFLOAD_LAYERS=10
```

Consult you favorite LLM on how many layers to offload based on your specs (amount of VRAM and RAM) given the model you want to run.
