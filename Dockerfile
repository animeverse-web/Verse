FROM python:3.11-slim

# ffmpeg optional hai (video check/convert ke liye). 256MB RAM par band rakho.
# Chalane ke liye Back4app me build arg: INSTALL_FFMPEG=1
ARG INSTALL_FFMPEG=0

WORKDIR /app

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PORT=8000 \
    AUTO_RESTART=0 \
    PYRO_TRANSMISSIONS=3 \
    STREAM_POOL=3 \
    SEG_CHUNKS=2 \
    PREFETCH=2 \
    VIDEO_INFO=0 \
    AUTO_CONVERT=0

RUN if [ "$INSTALL_FFMPEG" = "1" ]; then \
      apt-get update && apt-get install -y --no-install-recommends ffmpeg \
      && rm -rf /var/lib/apt/lists/*; \
    fi

COPY requirements.txt .
RUN pip install -r requirements.txt

COPY main.py tgdl.py media_fix.py autorestart.py ./

EXPOSE 8000
CMD ["python", "main.py"]
