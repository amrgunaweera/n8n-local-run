# Local n8n Setup

Self-contained local [n8n](https://n8n.io/) setup for running your own automations.

## Prerequisites

- **Node.js** `>= 24.0.0` (verified with `v24.22.2`)

## Quick Start

1. Install dependencies (already done if `node_modules` exists):
   ```powershell
   npm install
   ```

2. Start n8n:
   ```powershell
   npm start
   ```

3. Open the n8n editor in your browser:
   http://localhost:5678

## Configuration & Data

- **Data directory:** All workflows, credentials, and the local SQLite database are stored in `.n8n-data/` inside this folder (git-ignored).
- **Environment variables:** Copy `.env.example` to `.env` (auto-created on first `npm start`) to customize port, host, webhook URL, or timezone.
- **Updating n8n:** Run `npm update n8n` to pull the latest compatible version.
