# demo-mcp-server

## Setup
1. Copy `.env.template` to `.env` and update any environment variables
```
cp .env.template .env
```
2. Create a virtual environment:
```
uv venv
```
3. Activate it:
```
source .venv/bin/activate
```
4. Install packages:
```
uv sync
```

## Running the MCP server

### Locally
Run with:
```
./start.sh
```

### Docker
Ensure the local image is built:
```
./scripts/build-image.sh
```

Run it with Docker:
```
docker compose up
```

Check that image is running:
```
docker ps
```

You can bash into the image with:
```
docker exec -it CONTAINER_ID bash
```

## Using MCP Inspector
You can verify the MCP Server using the MCP Inspector:
```
npx @modelcontextprotocol/inspector
```
