# Firebase MCP Server Dockerfile
# This Dockerfile creates a containerized Firebase MCP server for use with
# Docker MCP clients and other MCP-compatible tools.

FROM node:20-alpine

# Install firebase-tools globally from npm
# This is the same as running: npx -y firebase-tools@latest mcp
RUN npm install -g firebase-tools@latest

# Set working directory
WORKDIR /app

# Expose MCP server via stdio
# The MCP protocol uses stdio for communication, so no ports need to be exposed

# Set the entrypoint to run the MCP server
ENTRYPOINT ["firebase", "mcp"]
