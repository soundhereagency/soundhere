# Agent and crawler entry points on soundhere.com

| File | What it is |
|---|---|
| https://soundhere.com/llms.txt | Site guide for LLMs |
| https://soundhere.com/llms-full.txt | Full-text version of the site guide |
| https://soundhere.com/.well-known/agents.json | Index of every agent entry point (MCP, A2A, OpenAPI, WebMCP) |
| https://soundhere.com/.well-known/mcp/server-card.json | MCP server card (also at `/.well-known/mcp.json`) |
| https://soundhere.com/.well-known/mcp/campaign-guide | The Campaign Guide MCP server (Streamable HTTP) |
| https://soundhere.com/.well-known/agent-card.json | A2A agent card |
| https://soundhere.com/.well-known/webmcp.json | WebMCP manifest for in-browser tools |
| https://soundhere.com/openapi.json | Read-only site API (also at `/swagger.json`) |
| https://soundhere.com/.well-known/api-catalog | API catalog (RFC 9727) |
| https://soundhere.com/.well-known/agent-skills/index.json | Agent Skills index |
| https://soundhere.com/ai.txt | AI use policy |
| https://soundhere.com/robots.txt | Crawler rules, with Content Signals (search, AI answers and AI training allowed) |
| https://soundhere.com/sitemap.xml | Sitemap |
| `https://soundhere.com/<page>.md` | Markdown version of any public page |
| https://soundhere.com/.well-known/security.txt | Security contact (RFC 9116) |

Pages carry `Link` headers pointing to the sitemap, `llms.txt`, the OpenAPI description, the API catalog and each page's Markdown version.
