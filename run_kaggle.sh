#!/usr/bin/env bash
# Standalone runner for when you've cloned the repo directly (e.g. via
# `git clone` in a Kaggle notebook, or on a CPU VM). Not needed if you use
# the notebook (ai_image_generator_kaggle.ipynb), which does this for you.
set -euo pipefail
cd "$(dirname "$0")"

echo "Installing dependencies..."
pip install -q --upgrade pip
# pygit2 is intentionally NOT installed - it's only for auto-updates and fails to build on Kaggle.
# launch.py (what we run) does not need it.
pip install -q -r requirements_versions.txt
# Compatibility pins (Gradio 3.41.2 breaks with the newest starlette/fastapi/jinja2).
pip install -q "starlette==0.36.3" "fastapi==0.109.2" "jinja2==3.1.6"

# Ensure the negative.txt word list exists (usually missing on a fresh checkout).
NEG="models/prompt_expansion/ai_image_generator_expansion/negative.txt"
if [ ! -f "$NEG" ]; then
    mkdir -p "$(dirname "$NEG")"
    printf '%s\n' \
        "blurry" "low quality" "low resolution" "deformed" "bad anatomy" \
        "extra fingers" "missing fingers" "mutated" "bad proportions" \
        "disfigured" "fused fingers" "long neck" "cross-eyed" "out of frame" \
        "watermark" "text" "logo" "jpeg artifacts" "noise" "grainy" \
        "ugly" "poor" "terrible" "awful" "duplicate" "mutilated" \
        "malformed" "extra limbs" "missing arms" "missing legs" "too many fingers" > "$NEG"
    echo "Created $NEG"
fi

# Launch. --share publishes a gradio.live URL.
# On a GPU machine drop --always-cpu and add --always-high-vram instead.
python launch.py \
    --share \
    --listen 0.0.0.0 \
    --port 7860 \
    --disable-analytics \
    "${@}"
