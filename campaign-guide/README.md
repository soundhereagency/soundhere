# Sound Here Campaign Guide (MCP server)

A public [Model Context Protocol](https://modelcontextprotocol.io/) server for planning street team, brand ambassador, event staffing and yard sign campaigns with Sound Here.

| | |
|---|---|
| URL | `https://soundhere.com/.well-known/mcp/campaign-guide` |
| Transport | Streamable HTTP (MCP protocol 2025-06-18) |
| Sign-in | None needed. Optional OAuth sign-in for invited Sound Here members |
| Registry name | `com.soundhere/campaign-guide`, see [server.json](server.json) |
| Server card | https://soundhere.com/.well-known/mcp/server-card.json |
| Rate limit | 60 requests per minute per IP |

## Connect

**Claude** (claude.ai, desktop and mobile)
Settings → Connectors → **Add custom connector** → paste the URL above.

**Claude Code**
```bash
claude mcp add --transport http sound-here https://soundhere.com/.well-known/mcp/campaign-guide
```

**ChatGPT**
Where your plan supports custom MCP connectors, add a new connector with the URL above and no authentication.

**Cursor:** add the server to `~/.cursor/mcp.json` (example: [examples/cursor-mcp.json](examples/cursor-mcp.json)).

**VS Code (Copilot agent mode):** add it to `.vscode/mcp.json` (example: [examples/vscode-mcp.json](examples/vscode-mcp.json)).

**Any MCP client:** point it at the URL as a Streamable HTTP server. To check it from a terminal, run [examples/initialize.sh](examples/initialize.sh).

## Tools
| Tool | What it does |
|---|---|
| `list_services` | Lists Sound Here's campaign types and service pages |
| `find_market` | Finds the market pages and the right phone number for a city or state |
| `check_coverage` | Checks any U.S. city, county, state or ZIP code |
| `suggest_campaign` | Suggests a general campaign approach for a goal, market, timeframe and budget band |
| `build_action_plan` | Turns a goal, location and details into a step-by-step campaign plan |
| `campaign_questions` | Returns the questions Sound Here uses to scope a campaign, by campaign type and industry |
| `yard_sign_placement_info` | Explains yard (bandit) sign printing and placement: drop and install, pickup, weekend directionals |
| `plan_yard_sign_campaign` | Plans a sign campaign by radius, markets or ZIP codes |
| `ask_sound_here` | Answers common questions (pricing, notice, insurance, sign sizes, reports and more), citing the source page |
| `contact_sound_here` | How to reach the team: phone by market, support hours, contact form |
| `submit_inquiry` | Sends an inquiry or RFP to the Sound Here team, **only after the person reviews it and confirms** |
| `member_account` | For invited members who signed in with OAuth |

## Prompts
| Prompt | What it does |
|---|---|
| `plan_campaign` | Interviews the person about industry, vision and goals, then builds a campaign plan |
| `yard_sign_campaign` | Works out markets, ZIP codes or radius, sign count and schedule |
| `request_review` | Collects contact details and the brief, confirms them, and submits them for review |

## Privacy and inquiries
- `submit_inquiry` needs a name, email, phone number and a short description of goals, plus an explicit confirmation (`confirm: true`) that the person reviewed the details and asked to send them.
- Inquiries go to the Sound Here team by email for a custom quote. They never sign anyone up for text messages or marketing lists.
- See the [Privacy policy](https://soundhere.com/privacy-policy/).

## Also available
- **A2A agent card:** https://soundhere.com/.well-known/agent-card.json
- **WebMCP tools** on soundhere.com pages, for browsers that support WebMCP.
- See [../DISCOVERY.md](../DISCOVERY.md) for everything else.
