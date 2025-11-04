# Dockerfile
FROM python:3.13-slim

# Install ffmpeg and uv
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg curl && \
    pip install --no-cache-dir uv && \
    rm -rf /var/lib/apt/lists/*

# Copy project
WORKDIR /app
COPY . /app

# Install Python deps with uv
RUN uv venv && uv pip install -e .

# Expose HTTP port
EXPOSE 8000

# Default command: HTTP mode
ENTRYPOINT ["sh", "-c", "uv run ffmpeg-tools --transport http --host 0.0.0.0 --port 8000 \"$@\"", "--"]
