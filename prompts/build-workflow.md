# AI Vibe-Coding Prompt Playbook for n8n

Use these prompts with any MCP-enabled AI coding assistant (Antigravity, Cursor, Claude Desktop, Windsurf, Claude Code) connected to your private n8n instance over `http://127.0.0.1:5678`.

---

## 1. Mobile App Support Triage (Sync Webhook)
> *"Create an inactive draft n8n workflow triggered by a `POST` Webhook at path `example-webhook`. Validate that `userId` and `message` exist in the JSON body, classify urgency (`normal` vs `high`), and return a clean JSON response `{"ok": true, "ticketId": ..., "priority": ...}` via Respond to Webhook."*

## 2. GitHub Release Notifier (HMAC-SHA256 + Queue)
> *"Create a draft n8n workflow triggered by a `POST` Webhook at path `github-events`. Filter for `release` published events, format a concise Markdown summary (repo, tag, author, changelog snippet), and send it to a Slack or Telegram notification node."*

## 3. Payment Webhook Handler (Stripe / RevenueCat)
> *"Create a draft n8n workflow triggered by a `POST` Webhook at path `payment-events`. Extract the event ID and customer email, check idempotency so duplicate events are ignored, update the user's subscription tier in Postgres, and send a confirmation email."*

## 4. Live Execution Debugging via MCP
> *"Inspect the last 3 failed executions of workflow `Mobile Support Webhook`, identify which node failed and why, and patch only the broken expression without modifying credentials."*
