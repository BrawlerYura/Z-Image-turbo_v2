# Используем базовый образ runpod для серверлесс
FROM runpod/worker-comfyui:5.5.1-base

# 1. Устанавливаем кастомные ноды (они занимают мало места, оставляем в образе)
RUN comfy node install --exit-on-fail comfyui-impact-subpack --mode remote
RUN comfy node install --exit-on-fail comfyui-impact-pack
RUN comfy node install --exit-on-fail rgthree-comfy
RUN comfy node install --exit-on-fail comfy-image-saver
RUN comfy node install --exit-on-fail comfyui-kjnodes
RUN comfy node install --exit-on-fail RES4LYF
RUN comfy node install --exit-on-fail crt-nodes
RUN comfy node install --exit-on-fail ControlAltAI-Nodes
RUN comfy node install --exit-on-fail was-node-suite-comfyui
RUN comfy node install --exit-on-fail ComfyUI_Comfyroll_CustomNodes

# 2. Создаем конфиг, который заставит ComfyUI искать модели на сетевом томе
RUN comfy model download --url https://huggingface.co/BrawlerYura/wg1rl_z-image/resolve/main/wg1rl_v3.safetensors --relative-path models/loras --filename wg1rl_v3.safetensors
RUN comfy model download --url https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/diffusion_models/z_image_turbo_nvfp4.safetensors --relative-path models/diffusion_models --filename z_image_turbo_nvfp4.safetensors
RUN comfy model download --url 'https://civitai.com/api/download/models/2452071?type=Model&format=SafeTensor' --relative-path models/loras --filename lenovo_z-image.safetensors
RUN comfy model download --url 'https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/text_encoders/qwen_3_4b_fp4_mixed.safetensors' --relative-path models/text_encoders --filename qwen_3_4b_fp4_mixed.safetensors
RUN comfy model download --url 'https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/vae/ae.safetensors' --relative-path models/vae --filename ae.safetensors
RUN comfy model download --url 'https://huggingface.co/uwg/upscaler/resolve/main/ESRGAN/4x_NMKD-Siax_200k.pth' --relative-path models/upscale_models --filename 4x_NMKD-Siax_200k.pth
RUN comfy model download --url 'https://huggingface.co/datasets/Gourieff/ReActor/resolve/main/models/sams/sam_vit_b_01ec64.pth' --relative-path models/sams --filename sam_vit_b_01ec64.pth
