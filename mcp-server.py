from fastmcp import FastMCP

mcp = FastMCP("Demo MCP Server", "0.1.0")

@mcp.tool
def greet(name: str) -> str:
    return f"Hello, {name}!"

if __name__ == "__main__":
    mcp.run(transport="sse", host="127.0.0.1", port=8000)
