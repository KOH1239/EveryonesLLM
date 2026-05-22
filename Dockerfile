FROM python:3.12-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive

# Install system packages
RUN apt-get update \
  && apt-get install -y --no-install-recommends \
       git \
       ffmpeg \
    libgomp1 \
  && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /workspace

# Upgrade pip
RUN python -m pip install --upgrade pip==25.1.1

# Install Python packages
COPY requirements.txt /tmp/requirements.txt
RUN python -m pip install --no-cache-dir -r /tmp/requirements.txt

# Register Jupyter kernel
RUN python -m ipykernel install \
  --sys-prefix \
  --name "nanogpt312" \
  --display-name "NanoGPT Python 3.12"

# Expose JupyterLab port
EXPOSE 8888

# Launch JupyterLab
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--allow-root", "--no-browser"]