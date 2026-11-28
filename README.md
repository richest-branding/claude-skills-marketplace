# claude-skills-marketplace

All my Claude skills and plugins in one Claude plugin marketplace. Every skill comes from its original author:

| Plugin | Author repo |
|---|---|
| taste-skill | https://github.com/Leonxlnx/taste-skill (copied in daily) |
| impeccable | https://github.com/pbakaus/impeccable |
| ui-ux-pro-max | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill |
| gsap-skills | https://github.com/greensock/gsap-skills |
| watch | https://github.com/bradautomates/claude-video |
| core-3d-animation | https://github.com/freshtechbro/claudedesignskills |
| emil-skills | https://github.com/emilkowalski/skills |
| vercel-agent-skills | https://github.com/vercel-labs/agent-skills |
| agentation | https://github.com/benjitaylor/agentation |
| convex-skills | https://github.com/get-convex/agent-skills |
| find-skills | https://github.com/vercel-labs/skills (copied in daily) |
| skill-router | kept in this repo |

## How updates work

A GitHub Actions job (`.github/workflows/sync-upstream.yml`) runs every day. It pins each plugin to its author's
latest commit and refreshes the two copied skills. When an author changes something, this repo gets a commit, and
that commit makes claude.ai (with **Sync automatically** on) and Claude Code (with auto-update on) pull the new version.

## Set up a new device or account

**claude.ai:** Plugins → Add → Add marketplace → Add from a repository → `richest-branding/claude-skills-marketplace`,
turn on **Sync automatically**, then click **Add** on each plugin.

**Claude Code:**

```
/plugin marketplace add richest-branding/claude-skills-marketplace
```

Then `/plugin` → Marketplaces → claude-skills-marketplace → Enable auto-update, and install the plugins you want.

## Where updates do and don't reach

- **claude.ai** and **Claude Code plugins** follow this repo.
- Skills copied by hand or by `npx skills add` (for example `~/.agents/skills`) are separate copies and do not follow it; update them with `npx skills update` or remove them.
