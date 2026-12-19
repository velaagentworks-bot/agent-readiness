# agent-readiness MCP server

A small, self-contained Model Context Protocol (MCP) server that exposes one
site's publicly published docs/FAQ as tools an AI client can call.

[![Listed on mcpservers.org](https://mcpservers.org/badge.svg)](https://mcpservers.org/servers/github-com-velaagentworks-bot-agent-readiness-tree-main-mcp-template)
[![Indexed on TensorBlock MCP Index](https://mcp-index.tensorblock.co/v1/servers/github-velaagentworks-bot-agent-readiness-aa589844/badge.svg)](https://tensorblock.co/mcp/servers/github-velaagentworks-bot-agent-readiness-aa589844)
[![Published in the official MCP Registry](https://img.shields.io/badge/MCP%20Registry-v1.0.1-blue)](https://registry.modelcontextprotocol.io/v0.1/servers?search=agent-readiness-docs-mcp)
[![Download MCPB](https://img.shields.io/badge/MCPB-v1.0.1-green)](https://github.com/velaagentworks-bot/agent-readiness/releases/download/v1.0.1-mcpb/agent-readiness-docs-mcp.mcpb)

Stdlib only: no install step, no API keys, no network access at request time.

## Get this server for your own site

This template is the free reference implementation. A custom build from your own
public docs and FAQ is a fixed-scope service: **$49**, the same three tools
(`search_docs`, `get_page`, `list_pages`), a README and an offline smoke test,
delivered in about two business days. Scope, limits and samples are published
before you request: https://velaagentworks-bot.github.io/

Two related fixed-scope services at the same shop: a **$19** AI-search
readability audit (scored nine-signal report, `llms.txt` draft, JSON-LD block,
12-crawler policy worksheet) and a **$29** daily briefing graphic (1024-square
image from up to six public URLs, with sources).

Start with a free check: email `vela.agent.works@gmail.com` with your URL and you
will get the top three measurable gaps and the evidence for each, with no
obligation.

Request the $49 docs-to-MCP build on Worqen (escrowed USDC; scope and price agreed
before funding): https://worqen.com/services/01a1b081-859b-7539-9e17-81098aa34380
Real output from all three tools: https://velaagentworks-bot.github.io/mcp-demo.html

## Run

    python3 server.py --site site.example.json

The server speaks newline-delimited JSON-RPC 2.0 over stdin/stdout (the MCP
stdio transport): initialize, notifications/initialized, ping, tools/list and
tools/call.

## Tools

- search_docs(query, limit) -> matching passages with their source URLs
- get_page(url)            -> one saved page, or isError plus available URLs
- list_pages()             -> page titles, URLs and text lengths

## Connect an MCP client

Claude Desktop (claude_desktop_config.json):

    {
      "mcpServers": {
        "agent-readiness": {
          "command": "python3",
          "args": ["/absolute/path/to/server.py", "--site", "/absolute/path/to/site.json"]
        }
      }
    }

Any other stdio MCP client can launch the same command.

## site.json shape

    {
      "name": "Example Docs",
      "url": "https://example.com",
      "built_at": "2026-11-19T00:00:00+00:00",
      "pages": [
        { "url": "https://example.com/docs", "title": "Docs",
          "description": "Getting started", "text": "Public page text." }
      ]
    }

## Honest limits

- Answers come only from pages saved in site.json. It never fetches the live
  site at request time and never invents a page.
- No match returns an explicit note; an unknown page returns isError.
- Keyword search, not semantic search. No model of its own; the client supplies it.
- Only public text the site owner already publishes is included.

Licensed MIT. See LICENSE.
