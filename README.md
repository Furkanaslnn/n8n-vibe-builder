<p align="center">
  <img src="docs/banner.jpg" alt="n8n-vibe-builder — AI Vibe-Coding & Private MCP Kit for Self-Hosted n8n" width="100%" />
</p>

<h1 align="center">n8n-vibe-builder</h1>

<p align="center">
  <strong>AI Vibe-Coding & Private MCP Kit for Self-Hosted n8n</strong><br/>
  Build, validate, and live-debug n8n workflows with AI over an encrypted SSH tunnel — with <strong>zero public exposure</strong>.
</p>

<p align="center">
  <a href="https://modelcontextprotocol.io/"><img src="https://img.shields.io/badge/Protocol-MCP-6E56CF?style=for-the-badge" alt="MCP" /></a>
  <a href="https://n8n.io/"><img src="https://img.shields.io/badge/n8n-Self--Hosted-EA4B71?style=for-the-badge" alt="n8n" /></a>
  <a href="https://github.com/Furkanaslnn/n8n-secure-proxy"><img src="https://img.shields.io/badge/Companion-n8n--secure--proxy-10B981?style=for-the-badge" alt="Companion Repo" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge" alt="MIT License" /></a>
</p>

---

## The Private-First n8n Ecosystem (2 Companion Projects)

Running self-hosted `n8n` in production raises two core engineering challenges: **how to build/debug workflows rapidly with AI** and **how to receive external webhooks without exposing n8n to the internet**. This repository is part of a 2-project open-source toolkit designed to work together:

| Project | Role | What It Gives You |
| :--- | :--- | :--- |
| **[n8n-vibe-builder](https://github.com/Furkanaslnn/n8n-vibe-builder)** *(this repo)* | **AI Workflow Development** | Connect Antigravity, Cursor, Claude Desktop, or Claude Code to your private n8n via **SSH Tunnel + MCP**, build real nodes from natural language, and debug failed executions live. |
| **[n8n-secure-proxy](https://github.com/Furkanaslnn/n8n-secure-proxy)** *(companion gateway)* | **Zero-Trust Webhook Security** | Expose **only allowlisted webhooks** via a hardened FastAPI gateway (~65–95 MB RAM) with HMAC-SHA256 / Bearer / IP auth, rate limiting, and optional **RabbitMQ Queue + DLQ** while keeping `/login`, `/rest/*`, and `/api/v1/*` 100% closed. |

> **Recommended Workflow:** Use **`n8n-vibe-builder`** to create & test your automation with AI on your private n8n instance → then add a 6-line allowlist entry in **[n8n-secure-proxy](https://github.com/Furkanaslnn/n8n-secure-proxy)** whenever that workflow needs to receive external webhooks (mobile apps, Stripe, WhatsApp, Telegram, GitHub).

---

## Architecture

```mermaid
flowchart LR
    DEV["Developer"] -->|"Natural Language Prompt"| AI["AI Coding Assistant<br/>(Antigravity / Cursor / Claude)"]
    AI <-->|"MCP (stdio / SSE)"| MCP["Local n8n MCP Server"]
    MCP -.->|"Private SSH Tunnel<br/>127.0.0.1:5678"| N8N["Private Self-Hosted n8n<br/>(Zero Public Exposure)"]
    PROXY["n8n-secure-proxy<br/>(Companion Repo)"] -.->|"Allowlisted Webhooks Only"| N8N
```

---

## Why Vibe-Code n8n Over a Private SSH Tunnel?

- **Zero Attack Surface:** Your n8n server stays bound exclusively to `127.0.0.1:5678`. No public editor login or REST API endpoints.
- **Schema-Accurate Node Creation:** Using `n8n-mcp` or n8n's native Instance-level MCP, your AI assistant reads real node schemas and expression syntax instead of guessing broken JSON.
- **Live Execution Debugging:** When a workflow fails, ask your AI assistant to inspect the latest execution error logs via MCP and patch only the failing node.
- **Copy-Paste Ready Templates:** Includes both community `n8n-mcp` and n8n v2.13+ native MCP configs, cross-platform SSH tunnel scripts (Linux/macOS/Windows), reusable prompt playbooks, and a ready-to-import workflow JSON.

---

## Repository Structure

```text
n8n-vibe-builder/
├── docs/
│   └── banner.jpg                   # Project hero banner
├── configs/
│   ├── mcp-community.example.json   # Community `n8n-mcp` (bundled node schemas + validation)
│   └── mcp-native.example.json      # n8n Native Instance-level MCP (n8n v2.13+)
├── scripts/
│   ├── ssh-tunnel.example.sh        # Linux / macOS private SSH tunnel helper
│   └── ssh-tunnel.example.ps1       # Windows PowerShell private SSH tunnel helper
├── prompts/
│   └── build-workflow.md            # Reusable AI prompt templates for production automations
└── workflows/
    └── mobile-support-webhook.json  # Ready-to-import example n8n workflow
```

---

## Quick Start (2 Minutes)

### 1. Clone the Repository

```bash
git clone https://github.com/Furkanaslnn/n8n-vibe-builder.git
cd n8n-vibe-builder
```

### 2. Open Your Private SSH Tunnel

```bash
# Linux / macOS
SSH_USER=your-user SSH_HOST=your-server-ip ./scripts/ssh-tunnel.example.sh

# Windows PowerShell
.\scripts\ssh-tunnel.example.ps1 -SshUser your-user -SshHost your-server-ip
```

Verify your private n8n is reachable locally at `http://127.0.0.1:5678`.

### 3. Connect Your AI Client via MCP

Pick either option and paste it into your AI client's MCP config (Antigravity, Cursor, Claude Desktop, Windsurf, or Claude Code):

- **Option A — Community `n8n-mcp` (Best for complex node validation):** [`configs/mcp-community.example.json`](configs/mcp-community.example.json) with your API key (`Settings > n8n API`).
- **Option B — n8n Native Instance-level MCP (n8n v2.13+):** Enable `Settings > Instance-level MCP` and use [`configs/mcp-native.example.json`](configs/mcp-native.example.json).

### 4. Start Building & Exposing Safely

1. Use the templates in [`prompts/build-workflow.md`](prompts/build-workflow.md) or import [`workflows/mobile-support-webhook.json`](workflows/mobile-support-webhook.json) to test immediately.
2. Ready to connect your workflow to a mobile app, Stripe, WhatsApp, or GitHub? Deploy **[n8n-secure-proxy](https://github.com/Furkanaslnn/n8n-secure-proxy)** in front of your private n8n instance!

---

## License

[MIT](LICENSE)
