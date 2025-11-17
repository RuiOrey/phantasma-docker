FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    python3 python3-pip python3-dev \
    build-essential \
    sox mpg123 \
    portaudio19-dev \
    libatlas-base-dev \
    ffmpeg \
    intel-opencl-icd \
    ocl-icd-libopencl1 \
    clinfo \
    git \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY phantasma/ /app/

RUN pip3 install --upgrade pip && pip3 install \
    sounddevice \
    openai-whisper \
    torch \
    flashlight \
    pvporcupine \
    requests \
    aiohttp \
    flask \
    tinytuya \
    python-miio \
    pywifi \
    psutil \
    httpx \
    ollama-python

CMD ["python3", "assistant.py"]

