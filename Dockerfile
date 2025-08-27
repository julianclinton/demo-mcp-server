FROM ghcr.io/astral-sh/uv:python3.13-bookworm-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY tools tools
COPY utils utils
COPY mcp-server.py .
COPY pyproject.toml .

RUN uv sync

# Set default command
CMD ["uv", "run", "mcp-server.py"]
