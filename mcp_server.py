from mcp.server import FastMCP

server = FastMCP("hello-mcp")

@server.tool()
def hello():
    """Returns a greeting"""
    return "Hello from MCP 👋"

if __name__ == "__main__":
    server.run()
