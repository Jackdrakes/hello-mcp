# Use Python 3.12 slim image as base
FROM python:3.12-slim as base

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Set working directory
WORKDIR /app

# Copy project files
COPY pyproject.toml README.md ./
COPY mcp_server.py ./

# Sync dependencies using uv (for better Docker layer caching)
RUN uv sync

# Expose port (MCP servers typically use stdio, but keeping for flexibility)
EXPOSE 8000

# Run the MCP server using uv run
CMD ["uv", "run", "mcp_server.py"]

