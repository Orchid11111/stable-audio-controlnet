
source /yangliusha01/miniconda3/bin/activate
conda activate audio
export HF_ENDPOINT=https://hf-mirror.com
export GRADIO_SERVER_NAME=0.0.0.0
export GRADIO_SERVER_PORT=7860
export GRADIO_ALLOWED_ORIGINS="*"

python run_gradio.py \
--model-config ./model_config.json \
--ckpt-path ./model.safetensors \
--pretransform-ckpt-path ./diffusion_pytorch_model.safetensors \
--model-half
#CUDA 驱动版本过低