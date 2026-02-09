# clean base image containing only comfyui, comfy-cli and comfyui-manager
FROM runpod/worker-comfyui:5.5.1-base

# install custom nodes into comfyui (first node with --mode remote to fetch updated cache)
# No registry-verified custom nodes to install.
# The following unknown_registry nodes could not be resolved (no aux_id provided) and are therefore skipped:
# - MarkdownNote
# - MarkdownNote
# - MarkdownNote
# - MarkdownNote

# download models into comfyui
RUN comfy model download --url https://huggingface.co/Comfy-Org/stable-diffusion-v1-5-archive/resolve/main/v1-5-pruned-emaonly-fp16.safetensors?download=true --relative-path models/checkpoints --filename v1-5-pruned-emaonly-fp16.safetensors

# copy all input data (like images or videos) into comfyui (uncomment and adjust if needed)
# COPY input/ /comfyui/input/
