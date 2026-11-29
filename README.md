# Sky Segmentation with SegFormer and Guided Filtering

This project explores sky segmentation for an Android app that replaces the sky or the background behind a person with pixel art. The main notebook uses SegFormer-B0 and compares the model's output with morphological operations, blurring, and guided filtering.

The Docker image runs the main notebook in JupyterLab on the CPU.

## Run the image from Docker Hub

Install and start Docker Desktop, then run:

```bash
docker pull bellaniwassim/sky-segmentation:latest
docker run --name sky-segmentation -p 127.0.0.1:8888:8888 -v sky-segmentation-data:/project bellaniwassim/sky-segmentation:latest
```

The first run creates the container and a Docker volume called `sky-segmentation-data`. Docker initializes the empty volume with the project files from the image. JupyterLab prints a URL containing a token in the terminal. Open the URL beginning with `http://127.0.0.1:8888/lab?token=...` in your browser, then open `sky_segmentation_pipeline.ipynb` and run its cells.

The first model download requires an internet connection. The notebook downloads the SegFormer-B0 weights from Hugging Face when they are not already cached.

Stop JupyterLab by pressing `Ctrl+C` in the terminal and confirming if prompted. To start the same container again, run:

```bash
docker start -ai sky-segmentation
```

The named volume keeps changes to `/project`, including notebook edits, between runs. If you remove the container, you can create it again using the first `docker run` command and the same volume. An existing volume retains its contents when the image is updated.

## Files needed for the evaluation

The published image contains the three example photos and background used for the visual comparisons. Its `assets/test set` and `onnx_models` folders are empty. To run the 70% evaluation cell, add the paired images and masks to `assets/test set/test-images` and `assets/test set/test-masks`, and place the 1024 x 1024 FP32 ONNX model at `onnx_models/segformer_b0_ade_1024_fp32.onnx` inside the project volume.

The image also contains `sam3_mask_generation.ipynb`, which was prepared for Google Colab. Running its SAM 3 cells requires a separate SAM 3 setup, access to the gated checkpoint, and a compatible GPU environment.

## Build locally

From the project directory, run:

```bash
docker build -t sky-segmentation .
docker run --name sky-segmentation-local -p 127.0.0.1:8888:8888 -v sky-segmentation-local-data:/project sky-segmentation
```

The Dockerfile copies the notebooks, PDF, assets, and `onnx_models` directory present in the build context. It installs CPU PyTorch, ONNX Runtime, OpenCV, Transformers, and JupyterLab.
