# AI Image Generator — Kaggle (free GPU) quick start

Run the app on Kaggle's free P100 GPUs without your own hardware.

## One-time
1. Push this project to a GitHub repo (so Kaggle can clone it), e.g.
   `ai-image-generator`. The `ai_image_generator_kaggle.ipynb` in this repo is the notebook
   you'll open on Kaggle.
2. Sign in at [kaggle.com](https://kaggle.com) (free account).

## Run
1. In Kaggle, click **Notebooks > New Notebook > From URL** and paste the URL of
   `ai_image_generator_kaggle.ipynb` in your repo (or upload the file).
2. In the notebook, set **Settings > Accelerator = GPU x2 (P100)**.
3. Edit the first code cell if you want to clone *your* repo instead of the upstream one
   (the default already points at this repo — `https://github.com/cleembus/ai-image-generator`):
   ```python
   REPO_URL = "https://github.com/<you>/ai-image-generator"
   ```
4. **Run all cells.** A `https://....gradio.live` link prints out near the end — open it in your
   browser to use the image generator.
5. When done, run the last cell to stop the server.

## What the notebook does for you
- Pins `starlette==0.36.3`, `fastapi==0.109.2`, `jinja2==3.1.6` (Gradio 3.41.2 is incompatible
  with the newest versions — without this the UI crashes with `TypeError: unhashable type: 'dict'`).
- Creates the `models/prompt_expansion/ai_image_generator_expansion/negative.txt` word list that is
  usually missing from a fresh checkout.
- Downloads the ~6.6 GB SDXL model on first run (Kaggle's P100s have the RAM/VRAM for it).

## Limits
- The `gradio.live` link is alive only while the session runs (~30 min of inactivity before
  Kaggle pauses it). Re-run the cells for a fresh link.
- First run is slowest (model download). Subsequent runs in the same session reuse the download.
