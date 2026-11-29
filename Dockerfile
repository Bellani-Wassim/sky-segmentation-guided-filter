FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /project

# The main notebook runs on the CPU, including its ONNX evaluation.
RUN pip install --no-cache-dir torch==2.8.0 --index-url https://download.pytorch.org/whl/cpu \
    && pip install --no-cache-dir \
        jupyterlab \
        matplotlib \
        numpy \
        onnxruntime \
        opencv-python-headless \
        pillow \
        transformers==4.56.2

COPY *.ipynb ./
COPY *.pdf ./
COPY assets/ ./assets/
COPY onnx_models/ ./onnx_models/

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
