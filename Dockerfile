# EmblemAI AgentWallet — Glama Servers scaffold
#
# Status: DRAFT / placeholder.
#
# The published npm CLI (`@emblemvault/agentwallet`, bin `emblemai`) does not
# currently expose a stdio MCP transport. It is an interactive TUI that
# authenticates to Hustle/EmblemAI over HTTP and loads plugins (hustle-x402).
# The real MCP server is hosted at https://emblemvault.ai/api/mcp (OAuth 2.0
# + PKCE). This Dockerfile exists so that, if/when an `emblemai --mcp` or
# `emblemai mcp` stdio entrypoint is added upstream, Glama Servers can build
# and run it without further scaffolding.
#
# Until that flag lands, prefer the Glama Connectors submission pointing at
# the hosted HTTP endpoint.

FROM node:22-alpine

RUN apk add --no-cache git

RUN npm install -g @emblemvault/agentwallet@latest

WORKDIR /app

# Placeholder entrypoint. Replace with the stdio MCP invocation once the
# upstream CLI supports it, e.g. `emblemai --mcp` or `emblemai mcp stdio`.
ENTRYPOINT ["emblemai"]
CMD ["--help"]
