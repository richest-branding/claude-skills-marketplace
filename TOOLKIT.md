# Richest Branding Claude Toolkit

Every skill, plugin, connector, MCP server and tool the team uses with Claude, grouped by type of work.
Use it to see what is installed, what each one is for, and how to set it up on a new account, PC or project folder.

Last checked: 29 November 2026.

## Contents

- [Status key](#status-key)
- [Quick setup (about 5 minutes)](#quick-setup-about-5-minutes)
- Tools by type of work:
  - [1. Web and app development](#1-web-and-app-development)
  - [2. UI components and design](#2-ui-components-and-design)
  - [3. Web motion and web 3D](#3-web-motion-and-web-3d)
  - [4. 3D models and renders (Blender)](#4-3d-models-and-renders-blender)
  - [5. Images, video and audio](#5-images-video-and-audio)
  - [6. Branding and packaging](#6-branding-and-packaging)
  - [7. SEO, AEO and GEO](#7-seo-aeo-and-geo)
  - [8. Ads, CRM and reporting](#8-ads-crm-and-reporting)
  - [9. Scraping, research and leads](#9-scraping-research-and-leads)
  - [10. Claude setup, quality and security](#10-claude-setup-quality-and-security)
- [Not installed on purpose](#not-installed-on-purpose)
- [How MCP servers and connectors are set up](#how-mcp-servers-and-connectors-are-set-up)
- [Setup in detail](#setup-in-detail)
- [Troubleshooting](#troubleshooting)
- [Where to find more plugins](#where-to-find-more-plugins)

## Status key

| Status | Meaning |
|---|---|
| ✅ Installed | Installed and working. |
| 🔑 Installed, needs you | Installed, but it needs a sign-in, an API key or a desktop app running first. The **Setup** column says what. |
| ⏸ Held | Requested but not installed yet, for the reason given. |
| ❌ Not installed | On the "do not install" list. |
| 🗑 Removed | Was installed and has been removed. |

The **Works in** column uses these words:

| Value | Meaning |
|---|---|
| Everywhere | claude.ai on web and mobile, Claude Desktop and Claude Code. Connectors and claude.ai plugins follow your Claude account to every device. |
| Claude Code | Claude Code in a terminal, or the Code tab of Claude Desktop. It runs on the PC, so each PC installs it once (the setup script does this). |
| This PC | Installed by hand on one PC only. |

The **How it works** column uses these words:

| Kind | How it works |
|---|---|
| Skill | Written instructions and reference files. Claude loads them by itself when a task matches, or when you type `/skill-name`. Nothing runs in the background. |
| Plugin | A package that installs skills, commands, agents, hooks and MCP servers together. |
| MCP server / Connector | A small server that gives Claude live tools that call a service (Figma, GA4, Blender…). A connector is an MCP server added to your Claude account, so it works on every device. |
| Hook | A script that runs automatically on an event, for example before a shell command. |
| CLI | A command-line program that a skill calls, installed on the PC. |

Where plugins come from:

| Source | Short name in the tables |
|---|---|
| Your own marketplace, [richest-branding/claude-skills-marketplace](https://github.com/richest-branding/claude-skills-marketplace) | **my-skills** |
| Anthropic's verified marketplaces, [claude-plugins-official](https://github.com/anthropics/claude-plugins-official) and [knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | **official** |
| The plugin directory on claude.ai | **directory** |

---

## Quick setup (about 5 minutes)

1. **New PC (Claude Code).** Install Node.js 22+, Git, Python 3.12+ and uv. Then run this one command in PowerShell:

   ```powershell
   irm https://raw.githubusercontent.com/richest-branding/claude-skills-marketplace/main/scripts/setup.ps1 | iex
   ```

   It adds the 3 marketplaces, installs every plugin, installs the helper command-line tools and turns on the Advisor.
   Restart Claude Code, run `/mcp`, and sign in to each server marked **Needs authentication**.

2. **New Claude account (claude.ai).** Go to **Customize → Plugins → Add → Add marketplace**, enter `richest-branding/claude-skills-marketplace` and turn on **Sync automatically**. Click **Add** on each plugin, then add the connectors in [Setup in detail](#setup-in-detail).

3. **New project folder.** Nothing to do. Everything above is installed for your user, so it works in every folder. See [New local project folder](#c-new-local-project-folder) if you want the project itself to tell teammates which plugins to use.

---

## 1. Web and app development

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| Vercel agent skills | Plugin (my-skills) | ✅ | Everywhere | Vercel's rules for fast React and Next.js, React Native, component patterns, view transitions, web design guidelines and deploying to Vercel. | Every React, Next.js or React Native build and review. | Included in setup. | [GitHub](https://github.com/vercel-labs/agent-skills) |
| Modern Web Guidance | Plugin (official, Verified by Google Chrome) | ✅ | Everywhere | Up-to-date guidance from the browser teams so Claude uses modern CSS, HTML and browser APIs instead of old workarounds. | Any website or portal front end. | Included in setup. On claude.ai it is in the directory. | [GitHub](https://github.com/GoogleChrome/modern-web-guidance) |
| Context7 | MCP (official plugin + claude.ai connector) | 🔑 | Everywhere | Fetches the current docs and code examples for any library (Next.js, Tailwind, Prisma, Django, Spring…) while Claude codes. | Stops Claude using outdated APIs in every Python, Java, Node and React project. | Claude Code: `/mcp` → context7 → sign in. claude.ai: Connectors → Context7 → Connect. | [GitHub](https://github.com/upstash/context7) |
| Chrome DevTools MCP | MCP (official plugin) | ✅ | Claude Code | Google's server. Claude opens real Chrome, reads console and network errors, records performance traces, and checks Core Web Vitals and Lighthouse scores. | Debugging client sites, speed work before launch, technical SEO. | Included in setup. Needs Chrome installed. | [GitHub](https://github.com/ChromeDevTools/chrome-devtools-mcp) |
| Playwright MCP | MCP (official plugin) | ✅ | Claude Code | Microsoft's browser automation server: clicks, forms, screenshots and test scripts. | End-to-end tests and screenshots. | Included in setup. | [GitHub](https://github.com/microsoft/playwright-mcp) |
| agent-browser | Plugin (my-skills) + CLI | ✅ | Claude Code (skill also on claude.ai) | Vercel's fast browser control for agents. Uses far fewer tokens than Playwright MCP. | Everyday browsing, testing flows, pages that need clicks. Needed by agentation's self-driving mode. | Setup runs `npm i -g agent-browser` and `agent-browser install` (downloads its Chrome). | [GitHub](https://github.com/vercel-labs/agent-browser) |
| Convex skills | Plugin (my-skills) | ✅ | Everywhere | About 35 skills for the Convex backend: schema, auth, crons, migrations, billing and reviews. | Only projects that use Convex. | Included in setup. | [GitHub](https://github.com/get-convex/agent-skills) |
| Shopify Liquid skills | Plugin (official) | ✅ | Everywhere | Liquid basics, theme coding standards and accessibility rules for Shopify themes. | Client Shopify stores and theme edits. | Included in setup. | [GitHub](https://github.com/Shopify/liquid-skills) |
| Elephant-Goldfish Model (egm) | Plugin (my-skills) | ✅ | Everywhere | Google's method: write a spec with full context, then have fresh-context reviewers critique it before coding. | Planning a big portal feature or client app. Uses many tokens. | Included in setup. | [GitHub](https://github.com/google/elephant-goldfish-model) |
| Graphify | Plugin (my-skills) with a local MCP | ✅ | Claude Code (skill also on claude.ai) | Turns a codebase or folder into a knowledge graph, so Claude reads less code to answer questions. | Large, long-running codebases. Little value on small sites. | Included in setup. The MCP runs through `uvx`. The author's auto-update hooks are left out because their manifest loads them twice. | [GitHub](https://github.com/Graphify-Labs/graphify) |
| CLI-Anything | Plugin (my-skills) | ✅ | Everywhere | Builds command-line wrappers so agents can drive desktop apps. | Automating a desktop app that has no API. | Included in setup. | [GitHub](https://github.com/HKUDS/CLI-Anything) |
| Karpathy skills | Plugin (my-skills) | ✅ | Everywhere | Four coding rules: think first, keep it simple, make small changes, stay goal-driven. | Always on for coding. Costs almost no context. | Included in setup. | [GitHub](https://github.com/multica-ai/andrej-karpathy-skills) |
| gstack | Skill pack + hooks | ✅ | This PC | Garry Tan's 60+ role skills (`/review`, `/qa`, `/gstack-ship`, `/plan-eng-review`, `/office-hours`…) plus safety hooks that ask before `rm -rf`, `DROP TABLE` or a force-push. | Opinionated product, engineering and QA reviews on app builds. | Not in the setup script. It is per-PC and needs Bun. See [gstack](#gstack-per-pc). | [GitHub](https://github.com/garrytan/gstack) |
| REA | Plugin | ⏸ Held | — | A "reverse engineer anything" agent. | — | Held: our research found abnormal star growth and trojan copies circulating. Scan it with SkillSpector and decide before installing. | [GitHub](https://github.com/morluto/rea) |
| Advisor | Claude Code setting | ✅ | Claude Code | Sonnet does the work and Opus advises on the hard steps, so usage limits last longer. | Long builds. | Setup sets `"advisorModel": "opus"` in `~/.claude/settings.json`. Change it with `/advisor`. | [Docs](https://code.claude.com/docs/en/advisor) |

## 2. UI components and design

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| shadcn MCP | MCP (my-skills `ui-mcps`) | ✅ | Claude Code | Search, preview and install shadcn/ui components from any registry (Magic UI, Origin UI, React Bits…). | Every React or Next.js UI. | Included in setup. | [Docs](https://ui.shadcn.com/docs/mcp) |
| Magic UI MCP | MCP (my-skills `ui-mcps`) | ✅ | Claude Code | 150+ animated components (marquees, number tickers, shimmer buttons) built on shadcn and Tailwind. | Landing page effects. | Included in setup. | [Site](https://magicui.design/) |
| 21st.dev | Connector + plugin (my-skills `21st`) | ✅ connector · 🔑 plugin | Everywhere (connector) | The largest community library of shadcn-style components and blocks. | Finding a ready hero, pricing table or navbar to adapt. | The claude.ai connector is connected. The Claude Code plugin needs a key: get one at 21st.dev/mcp, then `setx API_KEY_21ST "<key>"` and restart. | [21st.dev/mcp](https://21st.dev/mcp) |
| Figma | Connector + plugin (official) | ✅ | Everywhere | Reads Figma designs into code, writes designs and components into Figma, makes FigJam diagrams. | Design-to-code handoff and design systems. | Connector is connected. In Claude Code: `/mcp` → figma → sign in. | [GitHub](https://github.com/figma/mcp-server-guide) |
| Mobbin | Connector + plugin (my-skills) | ✅ | Everywhere | Search 600,000+ real app screens and flows, plus a skill that redesigns a screen from real patterns. | Reference research before designing app screens. | Connector is connected. In Claude Code: `/mcp` → mobbin → sign in. | [GitHub](https://github.com/mobbin/skills) |
| Muzli | Connector | ✅ | Everywhere | Design inspiration search from Muzli. | Moodboards and visual references. | Connected on claude.ai. URL: `https://mcp.muz.li/mcp`. | [muz.li/mcp](https://muz.li/mcp/#connect) |
| taste-skill | Plugin (my-skills) | ✅ | Everywhere | Anti-generic design rules for landing pages, portfolios and redesigns. | First choice for any new website design. | Included in setup. | [GitHub](https://github.com/Leonxlnx/taste-skill) |
| Taste-family extras | Plugin (my-skills `taste-extras`) | ✅ | Everywhere | brandkit, minimalist-ui, industrial-brutalist-ui, high-end-visual-design, redesign-existing-projects, image-to-code, imagegen-frontend-web and -mobile, stitch-design-taste, gpt-taste, full-output-enforcement, design-taste-frontend-v1. | Specific visual styles and image-first design. | Included in setup. This is a frozen copy: these skills are no longer in the author's repo, so they don't auto-update. | [GitHub](https://github.com/Leonxlnx/taste-skill) |
| impeccable | Plugin (my-skills) | ✅ | Everywhere | One skill with 24 commands: audit, critique, polish, typeset, colorize, harden, animate. | Improving an interface that already exists. | Included in setup. | [GitHub](https://github.com/pbakaus/impeccable) |
| ui-ux-pro-max | Plugin (my-skills) | ✅ | Everywhere | Searchable styles, palettes, font pairs and UX rules, plus banner, brand, slides and design-system skills. | Picking palettes and fonts fast. Banners and pitch slides. | Included in setup. | [GitHub](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) |
| frontend-design | Plugin (official) | ✅ | Everywhere | Anthropic's guidance for distinctive, non-template UI. | Loads on its own for UI work. | Included in setup. | [GitHub](https://github.com/anthropics/claude-plugins-official) |
| design (Anthropic) | Plugin (official) | ✅ | Everywhere | Design critique, design-system docs, UX copy, accessibility review, research synthesis, developer handoff. | Client reviews, accessibility checks, handoff. | Included in setup. Its Slack, Notion, Linear and Atlassian connectors need sign-in. | [GitHub](https://github.com/anthropics/knowledge-work-plugins) |
| agentation | Plugin (my-skills) | ✅ | Everywhere | A toolbar on a live Next.js page: click elements and leave notes for Claude. Also an autonomous critique mode. | Precise UI feedback during builds. | Included in setup. | [GitHub](https://github.com/benjitaylor/agentation) |
| Hallmark | Plugin (my-skills) | ✅ | Everywhere | Anti-slop design skill from Together AI with 50 themes and a real-browser check. | A second opinion next to impeccable. | Included in setup. | [GitHub](https://github.com/Nutlope/hallmark) |
| unslop | Plugin (my-skills) | ✅ | Everywhere | Turns AI-looking UI into a designed interface with its own character. | Cleaning up vibe-coded pages. | Included in setup. | [GitHub](https://github.com/heydamir/unslop) |

## 3. Web motion and web 3D

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| GSAP skills | Plugin (my-skills) | ✅ | Everywhere | Official GSAP skills: tweens, timelines, ScrollTrigger, SplitText, Flip, React hooks, performance. | Scroll stories, text reveals, page transitions. | Included in setup. | [GitHub](https://github.com/greensock/gsap-skills) |
| core-3d-animation | Plugin (my-skills) | ✅ | Everywhere | Three.js, React Three Fiber, Babylon.js, GSAP ScrollTrigger and Motion, with a specialist agent for each. | 3D product viewers and WebGL heroes. | Included in setup. | [GitHub](https://github.com/freshtechbro/claudedesignskills) |
| emil-skills | Plugin (my-skills) | ✅ | Everywhere | Emil Kowalski's animation and polish skills: animate, apple-design, gestures, improve-animations, Sonner toasts. | Deciding what should move and how it should feel. | Included in setup. | [GitHub](https://github.com/emilkowalski/skills) |
| reanimate | Plugin (my-skills) | ✅ | Everywhere (runs in Claude Code) | Copies an animation from a live site, video or GIF, then compares frame by frame until it matches. | "Make it move like this site." | Included in setup. Needs Bun (setup installs it). The author has only tested macOS and Linux. | [GitHub](https://github.com/NiazMorshed2007/reanimate) |
| Spline MCP | Connector (custom) | 🔑 | Everywhere | Create and edit Spline 3D scenes from Claude. | Quick 3D hero scenes without writing Three.js. | Added on claude.ai: Connectors → Spline → Connect and sign in. URL: `https://mcp.spline.design/mcp`. | [spline.design/mcp](https://spline.design/mcp) |

## 4. 3D models and renders (Blender)

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| Blender MCP | MCP (my-skills `mcp-for-blender`) | 🔑 | Claude Code | Claude controls Blender: objects, materials, lighting, cameras, Python. It can also pull models from Hunyuan3D, Rodin or Sketchfab. | Scene blocking, product-shot setups, batch edits. Save before each session; it runs Python without a sandbox. | Included in setup. Then install the Blender add-on from the repo, open Blender, and click **Connect** in the add-on's sidebar panel. | [GitHub](https://github.com/ahujasid/blender-mcp) |
| blender-skills | Plugin (my-skills) | ✅ | Everywhere | 94 skills for Blender modeling, materials, lighting, rendering and pipeline work. | Pair with Blender MCP. | Included in setup. | [GitHub](https://github.com/arjun988/blender-skills) |
| Tripo MCP | MCP (my-skills `tripo-mcp`) | 🔑 | Claude Code | Text or image to 3D model through Tripo AI, placed into Blender. | Quick concept models. | Included in setup. Install the Tripo AI Blender add-on from tripo3d.ai and start it in Blender. The MCP is still alpha. | [GitHub](https://github.com/Tripo-Developer/tripo-mcp) |
| Hunyuan3D-2 | 3D model generator | ✅ through Blender MCP | Claude Code | Tencent's 3D generator, strongest for textures and PBR materials. | High-quality textured assets. | Turn on the Hunyuan3D option in the Blender MCP add-on panel. Running the model yourself needs a large NVIDIA GPU and a big download, so it is not installed locally. | [GitHub](https://github.com/Tencent-Hunyuan/Hunyuan3D-2) |

## 5. Images, video and audio

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| Magnific | Connector (custom) | ✅ | Everywhere | Generates and edits images, video, audio and 3D, upscales, and searches licensed stock photos, vectors, icons and videos. | Hero images, upscaling client photos, stock for sites and ads. | Connected. URL: `https://mcp.magnific.com`. | [Magnific MCP](https://www.magnific.com/user/organization/mcp) |
| Adobe | Connector | ✅ | Everywhere | Photoshop-style edits, Adobe Express designs, Firefly boards, video resize and quick cuts, fonts, stock and PDF tools. | Retouching, resizing for every social format, PDFs and proposals. | Connected. | [Adobe](https://www.adobe.com) |
| watch | Plugin (my-skills) | ✅ | Claude Code | Lets Claude watch a video from a URL or file, using frames and the transcript. | Reference videos, competitor ads, client footage. | Included in setup. Needs yt-dlp and ffmpeg, which setup installs. | [GitHub](https://github.com/bradautomates/claude-video) |
| Higgsfield | Connector (custom) | 🔑 | Everywhere | 30+ image and video models in one place (Kling, Veo, Seedance, Minimax, Flux) with cinematic camera presets. | Ad videos, product animations, reels. Uses Higgsfield credits. | Connectors → Higgsfield → Connect. URL: `https://mcp.higgsfield.ai/mcp`. | [higgsfield.ai/mcp](https://higgsfield.ai/mcp) |
| fal.ai | Connector (custom) | 🔑 | Everywhere | 1,000+ image, video, audio and 3D models, pay per use. | Generation inside client apps and automations. | Connectors → fal.ai → Connect. URL: `https://mcp.fal.ai/mcp-relay` (no API-key header). | [fal.ai/mcp](https://fal.ai/mcp) |
| Remotion | Plugin (directory on claude.ai, my-skills in Code) | ✅ | Everywhere | Make videos as React code and render them to MP4. | Promos, explainers, data videos, templated social videos. | Included in setup. On claude.ai, add **Remotion** from the directory. | [GitHub](https://github.com/remotion-dev/claude-code-plugin) |
| lemo-opuscar | Plugin (my-skills) | ✅ | Everywhere | Makes short animated films in code across 99 film styles. | Experimental brand films. 30–60 minutes and many tokens per film. | Included in setup. | [GitHub](https://github.com/lemomo-ai/lemo-opuscar) |
| OpusClip / AI Producer | Connector + plugin | ✅ OpusClip · 🔑 AI Producer | Everywhere | Clips long videos into shorts, captions, schedules posts. AI Producer edits talking-head videos in chat. | Reels from interviews, client testimonials. | claude.ai: AI Producer → Finish setup. | [claude.com/plugins](https://claude.com/plugins) |

## 6. Branding and packaging

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| brandkit | Skill (in my-skills `taste-extras`) | ✅ | Everywhere | Generates premium brand-guideline boards, logo systems and identity decks as images. | Identity concepts and pitch boards. | Included in setup. | [GitHub](https://github.com/Leonxlnx/taste-skill) |
| marketing: brand-review | Command (official `marketing`) | ✅ | Everywhere | Checks content against a client's brand voice and guidelines. | Before copy or creative goes to a client. | Included in setup. | [GitHub](https://github.com/anthropics/knowledge-work-plugins) |
| Canva | Connector (in `marketing`) | 🔑 | Everywhere | Creates editable Canva designs from chat using brand kits and templates. | Social sets, templates, simple flyers and decks. | claude.ai: Connectors → Canva → Connect. Claude Code: `/mcp` → canva. | [Canva MCP](https://www.canva.com/canva-mcp/) |
| Adobe Express and InDesign tools | Part of the Adobe connector | ✅ | Everywhere | Express designs, template search, data merge into InDesign, IDML and PDF export. | Brochures, catalogues, print collateral. | Connected. | [Adobe Express](https://www.adobe.com/express/) |

## 7. SEO, AEO and GEO

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| claude-seo | Plugin (my-skills) | ✅ | Everywhere | Full SEO suite. `/seo audit` runs parallel agents for technical SEO, E-E-A-T, schema, content and GEO, then writes a prioritized plan. | Client audits, pitches, monthly checks. | Included in setup. | [GitHub](https://github.com/AgriciDaniel/claude-seo) |
| marketingskills (Corey Haines) | Plugin (my-skills `marketing-skills`) | ✅ | Everywhere | 50+ skills: copywriting, CRO, programmatic SEO, schema, AI-search optimization, ads, email, launches. | SEO content, landing-page copy, schema, AEO and GEO. | Included in setup. | [GitHub](https://github.com/coreyhaines31/marketingskills) |
| marketing: seo-audit | Command (official `marketing`) | ✅ | Everywhere | A lighter SEO audit. | Quick checks. | Included in setup. | [GitHub](https://github.com/anthropics/knowledge-work-plugins) |
| Search Console MCP (mcp-gsc) | Plugin (my-skills `mcp-search-console`) | 🔑 | Claude Code (skills also on claude.ai) | Reads Google Search Console: queries, pages, indexing, sitemaps, URL inspection. | Pages losing clicks, indexing problems, quick-win keywords. | Included in setup. Then follow the repo's Google credentials steps and set `GSC_CREDENTIALS_PATH` (service account) or `GSC_OAUTH_CLIENT_SECRETS_FILE`. | [GitHub](https://github.com/AminForou/mcp-gsc) |
| Google Analytics MCP | MCP (my-skills `google-marketing-mcps`) | 🔑 | Claude Code | Google's official read-only server for GA4 reports. | Traffic and conversion reports. | Included in setup. Then [set Google credentials](#google-credentials-ga4-google-ads). | [GitHub](https://github.com/googleanalytics/google-analytics-mcp) |
| OpenSEO | Plugin (my-skills) with a hosted MCP | 🔑 | Everywhere | Keyword and competitor research, site audits, rank tracking and AI-visibility tracking. | Self-serve SEO data. | claude.ai: OpenSEO → Finish setup → sign in. Claude Code: `/mcp` → openseo. | [GitHub](https://github.com/every-app/open-seo) |
| Ahrefs | Connector (in `marketing`) | 🔑 | Everywhere | Keywords, backlinks, rankings, site audit, competitor data. | Keyword research, link audits. Needs a paid Ahrefs plan. | Connectors → Ahrefs → Connect. | [Ahrefs](https://ahrefs.com) |
| Similarweb | Connector (in `marketing`) | 🔑 | Everywhere | Traffic estimates and channel mix for any website. | Competitor research for pitches. | claude.ai: Connect. In Claude Code its sign-in is currently refused by Similarweb (HTTP 403). | [Similarweb](https://www.similarweb.com) |

## 8. Ads, CRM and reporting

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| marketing (Anthropic) | Plugin (official) | ✅ | Everywhere | Campaign plans, performance reports, competitive briefs, email sequences, content drafts. | Strategy decks and client reports. | Included in setup. | [GitHub](https://github.com/anthropics/knowledge-work-plugins) |
| Meta Ads (official) | Connector (custom) | 🔑 | Everywhere | Meta's own server: campaign insights, diagnostics, catalogs, and creating or editing campaigns and budgets. | Facebook and Instagram reports, audits and changes. It can change live campaigns, so keep approvals on. | Connectors → Meta Ads → Connect. URL: `https://mcp.facebook.com/ads`. | [Meta docs](https://developers.facebook.com/documentation/ads-commerce/ads-ai-connectors/ads-mcp-server/ads-mcp-server-overview) |
| Google Ads (official) | MCP (my-skills `google-marketing-mcps`) | 🔑 | Claude Code | Google's read-only server: list accounts and run any Google Ads report. | Search and Performance Max reporting. | Included in setup. Needs a Google Ads developer token plus [Google credentials](#google-credentials-ga4-google-ads). | [GitHub](https://github.com/googleads/google-ads-mcp) |
| HubSpot | Connector (directory) | 🔑 | Everywhere | CRM contacts, deals and marketing data. | Clients on HubSpot. | claude.ai: Connectors → HubSpot → Connect. The HubSpot server inside the `marketing` plugin fails in Claude Code ("does not support dynamic client registration"); use the claude.ai connector. | [HubSpot](https://www.hubspot.com) |
| Supermetrics | Connector (in `marketing`, and directory) | 🔑 | Everywhere | Pulls ad, analytics and social data into Claude. | Cross-channel monthly reports. | Connectors → Supermetrics → Connect. | [Supermetrics](https://supermetrics.com/) |

## 9. Scraping, research and leads

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| Firecrawl | Connector + plugin (official) | ✅ | Everywhere | Scrape, crawl, map and search the web as clean data, plus company and people enrichment. | Competitor and content research, prospect lists. Uses Firecrawl credits. | Connector is connected. Claude Code: `/mcp` → firecrawl. | [Firecrawl](https://www.firecrawl.dev) |
| Claude in Chrome | Browser extension | ✅ | This PC (in Chrome) | Claude works in your real Chrome with your logins. | Ad dashboards, CMSs, sites you're signed in to. Never for passwords or payments. | Install from claude.com/claude-in-chrome on each PC. | [claude.com](https://claude.com/claude-in-chrome) |
| Apollo | Plugin (official) + connector (directory) | 🔑 | Everywhere | Search people and companies, reveal emails and phones, run outreach sequences. | B2B lead lists. Enrichment uses credits. | claude.ai: Connectors → Apollo.io → Connect. Claude Code: `/mcp` → apollo. | [apollo.io/product/mcp](https://www.apollo.io/product/mcp) |
| Apify | Connector (custom) | 🔑 | Everywhere | Thousands of ready-made scrapers (Google Maps, Instagram, TikTok…), paid per result. | When Firecrawl can't get structured data from a platform. Check each site's terms. | Connectors → Apify → Connect. URL: `https://mcp.apify.com`. | [docs.apify.com/mcp](https://docs.apify.com/platform/integrations/mcp) |
| Scrapling | Plugin (my-skills `scrapling-skill`) + MCP (`scrapling-mcp`) | ✅ | Claude Code (skill also on claude.ai) | A free local scraping framework that handles anti-bot pages. | Large scraping jobs where Firecrawl credits get expensive. | Included in setup. For browser-based fetching, run `uvx --from "scrapling[ai]" scrapling install` once. | [GitHub](https://github.com/d4vinci/Scrapling) |
| ScrapeGraphAI | Python library / MCP | ⏸ Held | — | An AI scraping library. | — | Held: it needs a paid ScrapeGraph or LLM API key. When you have one: `claude mcp add scrapegraph -s user -e SGAI_API_KEY=<key> -- uvx scrapegraph-mcp`. | [GitHub](https://github.com/ScrapeGraphAI/Scrapegraph-ai) |
| Agent-Reach | Skill + CLI | ⏸ Held | — | Reads X, Reddit, YouTube and Chinese platforms through your browser login cookies. | — | Held: skill scanners flag it, its installer has the agent follow a remote install file, and cookie use risks account bans. Scan it with SkillSpector and decide. | [GitHub](https://github.com/Panniantong/Agent-Reach) |

## 10. Claude setup, quality and security

| Tool | How it works | Status | Works in | What it does | Where to use it | Setup | Link |
|---|---|---|---|---|---|---|---|
| claude-code-setup | Plugin (official) | ✅ | Everywhere | Scans a project and recommends hooks, skills, MCP servers and subagents. | Setting up Claude Code on a new client project. | Included in setup. | [GitHub](https://github.com/anthropics/claude-plugins-official) |
| Claude Security | Plugin (official) | ✅ | Everywhere | Agents that find exploitable vulnerabilities, verify each one and propose patches. | Before launching portals and apps with logins or payments. | Included in setup. | [GitHub](https://github.com/anthropics/claude-plugins-official) |
| `/code-review`, `/simplify`, `/security-review` | Built into Claude Code (+ official `code-review` plugin) | ✅ | Claude Code only | Bug review of your changes, a cleanup pass, and a security review. | Before every commit or pull request. | Nothing to install. These are Claude Code commands, so they don't appear when you type `/` in claude.ai chat. Open the **Code** tab in Claude Desktop, or run `claude` in a terminal inside the project, then type them. | [Docs](https://code.claude.com/docs) |
| find-skills | Plugin (my-skills) | ✅ | Everywhere | Searches skills.sh for new skills and installs them. | When you need a capability you don't have. | Included in setup. | [GitHub](https://github.com/vercel-labs/skills) |
| SkillSpector (NVIDIA) | Plugin (my-skills) + CLI | ✅ | Everywhere (CLI on PC) | Scans a skill for malware and prompt injection before you install it. | Before adding any new repo to the marketplace. It is a first screen only. | Setup runs `python -m pip install --user skillspector`. The command lands in `%APPDATA%\Python\Python313\Scripts`; add that folder to PATH or call it by full path. | [GitHub](https://github.com/nvidia/skillspector) |
| Cloudflare security audit | Plugin (my-skills) | ✅ | Everywhere | Cloudflare's six-phase security audit method. | An alternative to Claude Security. | Included in setup. | [GitHub](https://github.com/cloudflare/security-audit-skill) |
| Strix | Plugin (my-skills `strix-skills`) + CLI | 🔑 | Everywhere (CLI on PC) | AI penetration testing: web app, API and OWASP Top 10 tests, fixing findings, CI scans. | Pentesting your own client apps before launch. Only test systems you're authorized to test. | Setup installs the CLI. Running it needs Docker Desktop and an LLM API key (`strix --help`). | [GitHub](https://github.com/usestrix/strix) |
| equity-research | Plugin (Anthropic financial-services) | ✅ | Everywhere | Stock earnings analysis, coverage reports, morning notes. | Investment research. | On claude.ai already. Claude Code: `claude plugin marketplace add anthropics/financial-services`, then `claude plugin install equity-research@claude-for-financial-services`. | [claude.com/plugins](https://claude.com/plugins) |
| skill-router | Plugin (was my-skills) | 🗑 Removed | — | Picked among installed skills. | Claude already matches skills on its own. | Removed from the marketplace, Claude Code and claude.ai. A backup copy is in `~/.agents/skills-removed/skill-router`. | — |

---

## Not installed on purpose

| Tool | Domain | Why not | Link |
|---|---|---|---|
| Superpowers | Dev workflow | On the "do not install" list. Overlaps gstack and egm. | [GitHub](https://github.com/obra/superpowers) |
| Astryx (Meta) | Dev | A React and StyleX component library, not a skill. | [GitHub](https://github.com/meta/astryx) |
| reverse-api-engineer | Dev | Rare use, no independent reviews. | [GitHub](https://github.com/kalil0321/reverse-api-engineer) |
| SkillOpt (Microsoft) | Dev | Research code; not needed for agency work. | [GitHub](https://github.com/microsoft/SkillOpt) |
| Aceternity UI MCP | UI | Copy-paste library; the shadcn and Magic UI MCPs cover it. | [Docs](https://ui.aceternity.com/docs/cli) |
| Meshy MCP | 3D | On the "do not install" list; Tripo and Hunyuan3D cover generation. | [meshy.ai/mcp](https://www.meshy.ai/mcp) |
| Runway MCP | Video | Higgsfield covers the same models. | [runway.com/mcp](https://runway.com/mcp) |
| earshot | Audio | No reviews yet. | [GitHub](https://github.com/Leonxlnx/earshot) |
| DaVinci Resolve MCP | Video | On the "do not install" list. | [GitHub](https://github.com/samuelgursky/davinci-resolve-mcp) |
| MoneyPrinterTurbo | Video | Generic stock-clip output. | [GitHub](https://github.com/harry0703/MoneyPrinterTurbo) |
| SE Ranking MCP | SEO | Ahrefs and OpenSEO cover it. | [seranking.com/mcp](https://seranking.com/mcp.html) |
| google-maps-scraper-kit | Leads | Breaks Google's terms; AGPL licence. | [GitHub](https://github.com/Mahanaicoach/google-maps-scraper-kit) |
| agency-agents | Setup | Role-play personas with no evidence of better output. | [GitHub](https://github.com/msitarzewski/agency-agents) |
| sellbird | Ads | A cold-email platform; deliverability and legal risk. | [GitHub](https://github.com/ethanplusai/sellbird) |
| Ponytail | Setup | Claims not reproduced; Karpathy skills cover it. | [GitHub](https://github.com/DietrichGebert/ponytail) |
| 0security | Security | Research preview; scores are self-reported. | [GitHub](https://github.com/0sec-labs/0security) |
| LottieFiles motion-design-skill | Motion | emil-skills and GSAP skills cover it. | [GitHub](https://github.com/LottieFiles/motion-design-skill) |
| geo-optimizer-skill | SEO | Scoring never independently checked; claude-seo covers GEO. | [GitHub](https://github.com/Auriti-Labs/geo-optimizer-skill) |

---

## How MCP servers and connectors are set up

An MCP server gives Claude new tools, for example "search Figma" or "run a GA4 report". There are three ways to set one up, from best to worst for a team:

| Way | Where it works | How to set it up | Used for |
|---|---|---|---|
| **1. claude.ai connector** (a remote MCP server) | Everywhere: web, mobile, Desktop and Claude Code on any PC signed in to the account | claude.ai → **Customize → Plugins → Add → Add custom connector** → name + URL → **Add** → **Connect** and sign in. For directory connectors, use **Browse** and click **Connect**. | Context7, Figma, Mobbin, Muzli, Magnific, Adobe, Firecrawl, 21st.dev, Spline, Higgsfield, fal.ai, Apify, Meta Ads, Apollo, HubSpot, Supermetrics, Canva |
| **2. MCP inside a plugin** | Claude Code on every PC that installs the plugin (setup script) | Nothing extra; the plugin's `.mcp.json` starts the server. Sign in with `/mcp` if it asks. | Chrome DevTools, Playwright, shadcn, Magic UI, Blender, Tripo, Graphify, Search Console, GA4, Google Ads, Scrapling |
| **3. Manual `claude mcp add`** | One PC | `claude mcp add <name> -s user -- <command>` for local servers, or `claude mcp add --transport http <name> <url>` for remote ones | One-offs and trials |

Local servers (way 2 and 3) can't run on claude.ai web or mobile, because they run as programs on your PC.

### Custom connector URLs

| Connector | URL |
|---|---|
| Magnific | `https://mcp.magnific.com` |
| Muzli | `https://mcp.muz.li/mcp` |
| Spline | `https://mcp.spline.design/mcp` |
| Higgsfield | `https://mcp.higgsfield.ai/mcp` |
| fal.ai | `https://mcp.fal.ai/mcp-relay` |
| Apify | `https://mcp.apify.com` |
| Meta Ads | `https://mcp.facebook.com/ads` |
| 21st.dev | added on this account as a custom connector; see [21st.dev/mcp](https://21st.dev/mcp) |

On a Team or Enterprise plan, an Owner must add custom connectors first. After that, each member clicks **Connect**.

### API keys

Never paste keys into chat. Set them as Windows user environment variables, then restart Claude:

```powershell
setx API_KEY_21ST "your-21st-key"
```

### Google credentials (GA4, Google Ads)

1. Install the [Google Cloud CLI](https://cloud.google.com/sdk/docs/install).
2. Sign in with the account that can see the client's GA4 or Ads data. Choose the scopes your server's README lists (analytics.readonly for GA4, adwords for Google Ads):

   ```powershell
   gcloud auth application-default login --scopes https://www.googleapis.com/auth/analytics.readonly,https://www.googleapis.com/auth/adwords,https://www.googleapis.com/auth/cloud-platform
   ```

3. Store the path it prints, and your Google Cloud project ID:

   ```powershell
   setx GOOGLE_APPLICATION_CREDENTIALS "C:\Users\<you>\AppData\Roaming\gcloud\application_default_credentials.json"
   ```

   ```powershell
   setx GOOGLE_CLOUD_PROJECT "your-project-id"
   ```

4. Google Ads also needs a developer token from your Google Ads Manager account; see the [google-ads-mcp README](https://github.com/googleads/google-ads-mcp).
5. Restart Claude Code and check with `claude mcp list`.

---

## Setup in detail

### A. New Claude account (claude.ai)

1. **Marketplace.** Customize → **Plugins** → **Add** → **Add marketplace** → `richest-branding/claude-skills-marketplace` → turn on **Sync automatically**.
2. **Add the plugins.** Search for each one in Plugins, open it, and click **Add**. Click **Continue** on the "runs code" notice for plugins you trust.
   - **From my-skills:** Agentation, Blender skills, Claude seo, Cli anything, Cloudflare security audit, Convex skills, Core 3d animation, Elephant-Goldfish Model, Emil skills, Find skills, Graphify, Gsap skills, Hallmark, Impeccable, Karpathy skills, Lemo opuscar, Marketing skills, OpenSEO, Reanimate, Scrapling skill, Search Console MCP, Skillspector, Strix skills, Taste extras, Taste skill, Ui ux pro max, Unslop, Vercel agent skills, Watch.
   - **From the directory:** Modern Web Guidance, Remotion, Claude Security, claude-code-setup, frontend-design, Design, Marketing, liquid-skills, Figma, firecrawl, Mobbin, equity-research.
   - **Skip on claude.ai:** ui-mcps, tripo-mcp, scrapling-mcp, google-marketing-mcps and mcp-for-blender. They only run on a PC.
3. **Directory connectors.** Browse → search each name → **Connect**: Context7, Apollo.io, HubSpot, Supermetrics, Figma, Mobbin, Muzli, Firecrawl, Adobe, Canva, OpusClip.
4. **Custom connectors.** Add → **Add custom connector** with the URLs in [Custom connector URLs](#custom-connector-urls), then **Connect** each one.

### B. New PC (Claude Code)

1. Install the prerequisites:
   - Node.js 22+
   - Git
   - Python 3.12+
   - uv: `powershell -c "irm https://astral.sh/uv/install.ps1 | iex"`
   - Claude Code: `npm i -g @anthropic-ai/claude-code`, then sign in with `claude`
2. Run the setup script:

   ```powershell
   irm https://raw.githubusercontent.com/richest-branding/claude-skills-marketplace/main/scripts/setup.ps1 | iex
   ```

3. Restart Claude Code. Run `/mcp` and sign in to each server marked **Needs authentication**: context7, apollo, figma, firecrawl, mobbin, openseo, and the marketing plugin's connectors.
4. Optional, per PC:
   - gstack (next section)
   - Blender and Tripo add-ons ([section 4](#4-3d-models-and-renders-blender))
   - API keys ([API keys](#api-keys))
   - Google credentials ([Google credentials](#google-credentials-ga4-google-ads))
   - Docker for Strix
5. Check everything with `claude plugin list` and `claude mcp list`.

The Claude Desktop **Code** tab uses the same `~/.claude` settings, so it gets everything above too.

#### gstack (per PC)

Needs Git, Bun (installed by setup) and Node.js. In Git Bash:

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack && cd ~/.claude/skills/gstack && ./setup
```

gstack's README also asks you to add a CLAUDE.md rule that says "never use Claude in Chrome". **Don't add it.** The team uses Claude in Chrome.

Setup turns on three hooks: skill routing hints, skill contracts, and a guard that asks before destructive commands. You can turn any of them off with `gstack-config set <name> off`.

### C. New local project folder

Nothing to do. Plugins are installed at **user** scope, so they work in every folder on the PC.

To make a project tell teammates which plugins it needs, commit this as `.claude/settings.json` in the project. Claude Code then offers to install them when someone opens the folder.

```json
{
  "extraKnownMarketplaces": {
    "my-skills": { "source": { "source": "github", "repo": "richest-branding/claude-skills-marketplace" } }
  },
  "enabledPlugins": {
    "taste-skill@my-skills": true,
    "impeccable@my-skills": true,
    "vercel-agent-skills@my-skills": true
  }
}
```

---

## Troubleshooting

| Problem | Fix |
|---|---|
| Python MCP servers (Blender, Tripo, Graphify, Search Console, GA4, Google Ads, Scrapling) fail with "os error 32: The process cannot access the file" | Windows is locking uv's default cache folder. Point uv at another folder, then restart Claude: `Add-Content "$env:APPDATA\uv\uv.toml" 'cache-dir = "C:/Users/<you>/.cache/uv"'` |
| A plugin shows "Needs authentication" in `claude mcp list` | Run `/mcp` in Claude Code, pick the server, and sign in. |
| HubSpot or Asana fail with "does not support dynamic client registration" | Use their claude.ai connectors instead of the plugin's copy. |
| claude.ai says "1 plugin failed validation" or skips a plugin | Open Manage marketplaces and click the red or yellow badge to see why. Common causes: a top-level `bin/` folder, or a skill folder whose name doesn't match the skill. Fix the entry in `.claude-plugin/marketplace.json` and push. |
| `/watch` says setup needs attention | Install yt-dlp and ffmpeg: `winget install yt-dlp.yt-dlp Gyan.FFmpeg`. |
| Meta Ads **Connect** fails | In the connector's settings choose **Use your own OAuth client** and enter your Meta app ID (see Meta's Ads MCP docs). |
| shadcn or Playwright appear twice | They are also in Claude Desktop's own MCP config (`claude_desktop_config.json`). You can remove them there. |

---

## Where to find more plugins

| Resource | What it is |
|---|---|
| [Claude Code Plugins (Google Doc)](https://docs.google.com/document/d/1eLbeLUb8GHeYY5-lxSXhj7J8EpxxwFP-Te8-d6ywyGU/edit?tab=t.0) | Team list of Claude Code plugins to consider. |
| [Claude Advisor Setup (Google Doc)](https://docs.google.com/document/d/1YQ7ZJht2gwUkTG60ybQbfBJ2mMxiCWqFkj9gYEPRI1A/edit?tab=t.0#heading=h.2o51ogzhrcvk) | Notes on setting up the Advisor model. |
| [claude.com/plugins](https://claude.com/plugins) | Anthropic's plugin directory (what claude.ai shows under Browse). |
| [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) | Anthropic's verified Claude Code marketplace (300+ plugins). |
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | Anthropic's marketplace for business plugins (marketing, design, sales…). |
| [skills.sh](https://skills.sh) | Community skills directory; search it with `find-skills`. |
| [Advisor docs](https://code.claude.com/docs/en/advisor) | Official docs for `/advisor` and `advisorModel`. |

### Adding a new plugin to the team marketplace

1. Scan it first: `skillspector scan <path-or-repo>`.
2. Add an entry to `.claude-plugin/marketplace.json`:
   - If the author's repo is already a plugin (has `.claude-plugin/plugin.json`): `"source": {"source": "url", "url": "https://github.com/<owner>/<repo>.git"}`
   - If it's only a folder of skills: add `"strict": false, "skills": ["./skills/"]`
   - If it's a subfolder: `"source": {"source": "git-subdir", "url": "...", "path": "<folder>"}`
3. Run `python scripts/update_pins.py` to pin the latest commit, then `claude plugin validate .`.
4. Commit and push. The daily GitHub job keeps it updated from then on.
5. Add the plugin to `scripts/setup.ps1`, and add a row to this file.
