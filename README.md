# claude-skills-marketplace

Richest Branding's Claude plugin marketplace: design, UI, motion, 3D, video, SEO, marketing, scraping and security skills, plus bundles of MCP servers.

**[TOOLKIT.md](TOOLKIT.md)** lists every tool the team uses, grouped by type of work. For each one it gives its status, what it does, where to use it and how to set it up.

## Set up in about 5 minutes

**New PC (Claude Code).** Run this in PowerShell:

```powershell
irm https://raw.githubusercontent.com/richest-branding/claude-skills-marketplace/main/scripts/setup.ps1 | iex
```

The script ([scripts/setup.ps1](scripts/setup.ps1)):
- adds this marketplace and Anthropic's official ones;
- installs every plugin;
- installs the helper command-line tools;
- turns on the Advisor.

When it finishes, run `/mcp` in Claude Code to sign in to the connectors that ask.

**New Claude account (claude.ai).**
1. Go to **Customize → Plugins → Add → Add marketplace**.
2. Enter `richest-branding/claude-skills-marketplace` and turn on **Sync automatically**.
3. Click **Add** on each plugin.
4. Add the connectors listed in [TOOLKIT.md](TOOLKIT.md#a-new-claude-account-claudeai).

## What's in this marketplace

38 plugins:
- Most of them point to the original author's repo, pinned to the author's latest commit.
- Seven live in this repo:
  - copies:
    - `taste-skill`
    - `find-skills`
    - `taste-extras`, a frozen copy of skills its author no longer publishes
  - MCP bundles:
    - `ui-mcps`
    - `google-marketing-mcps`
    - `tripo-mcp`
    - `scrapling-mcp`

Plugins that are in Anthropic's verified marketplaces aren't duplicated here. The setup script installs them from there. They include Context7, Chrome DevTools, Playwright, Modern Web Guidance, Figma, Firecrawl and Apollo.

## How updates work

A GitHub Actions job ([.github/workflows/sync-upstream.yml](.github/workflows/sync-upstream.yml)) runs every day:
1. It pins each plugin to its author's latest commit.
2. It refreshes the copied skills.

When an author changes something, this repo gets a commit. That commit makes claude.ai (with **Sync automatically** on) and Claude Code (with auto-update on) pull the new version.

To add a plugin, see [Adding a new plugin](TOOLKIT.md#adding-a-new-plugin-to-the-team-marketplace).
