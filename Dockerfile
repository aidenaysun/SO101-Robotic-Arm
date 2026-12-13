FROM python:3.12-slim-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        build-essential ca-certificates cmake ffmpeg git libgl1 libglib2.0-0 \
        libusb-1.0-0 pkg-config \
    && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.13.10 /uv /usr/local/bin/uv

WORKDIR /app
ENV PATH="/app/.venv/bin:$PATH" \
    UV_PYTHON_DOWNLOADS=never \
    PYTHONUNBUFFERED=1

COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-dev --no-install-project --no-cache

COPY . .
COPY robot-calibration/ /opt/lerobot/calibration/
ENV HF_LEROBOT_CALIBRATION=/opt/lerobot/calibration
CMD ["bash"]
