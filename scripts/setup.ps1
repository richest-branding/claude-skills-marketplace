# Richest Branding: one-command Claude Code setup for a new Windows PC or a new Claude account.
# Run in PowerShell:  irm https://raw.githubusercontent.com/richest-branding/claude-skills-marketplace/main/scripts/setup.ps1 | iex
# or, from a clone of this repo:  powershell -ExecutionPolicy Bypass -File scripts\setup.ps1
# Safe to run again: anything already installed is skipped.
# Needs: Claude Code (npm i -g @anthropic-ai/claude-code), Node.js 22+, Git, Python 3.12+ and uv.

$ErrorActionPreference = "Continue"

function Step($text) { Write-Host "`n== $text" -ForegroundColor Cyan }

Step "1/5 Marketplaces"
claude plugin marketplace add richest-branding/claude-skills-marketplace
claude plugin marketplace add anthropics/claude-plugins-official
claude plugin marketplace add anthropics/knowledge-work-plugins
claude plugin marketplace add anthropics/financial-services

Step "2/5 Verified plugins from Anthropic's official marketplaces"
$official = @("context7","chrome-devtools-mcp","playwright","modern-web-guidance","frontend-design","claude-code-setup",
              "claude-security","code-review","liquid-skills","apollo","figma","firecrawl")
foreach ($p in $official) { claude plugin install "$p@claude-plugins-official" }
foreach ($p in @("design","marketing")) { claude plugin install "$p@knowledge-work-plugins" }
claude plugin install "equity-research@claude-for-financial-services"

Step "3/5 Richest Branding marketplace plugins"
$ours = @(
  # design and UI
  "taste-skill","taste-extras","impeccable","ui-ux-pro-max","hallmark","unslop","agentation","mobbin","21st","ui-mcps",
  # web and app development
  "vercel-agent-skills","convex-skills","agent-browser","egm","graphify","cli-anything","karpathy-skills","find-skills",
  # motion and 3D
  "emil-skills","gsap-skills","core-3d-animation","reanimate","mcp-for-blender","blender-skills","tripo-mcp",
  # video
  "watch","remotion","lemo-opuscar",
  # SEO, marketing and ads
  "claude-seo","marketing-skills","mcp-search-console","openseo","google-marketing-mcps",
  # scraping
  "scrapling-skill","scrapling-mcp",
  # security
  "skillspector","cloudflare-security-audit","strix-skills"
)
foreach ($p in $ours) { claude plugin install "$p@my-skills" }

Step "4/5 Command-line tools some plugins need"
npm i -g agent-browser bun
agent-browser install
winget install --id yt-dlp.yt-dlp -e --accept-source-agreements --accept-package-agreements --silent
winget install --id Gyan.FFmpeg -e --accept-source-agreements --accept-package-agreements --silent
python -m pip install --user -q skillspector strix-agent
# uv's default cache folder can be locked by Windows on some PCs (error "os error 32").
# If Python MCP servers fail to start, run:  Add-Content "$env:APPDATA\uv\uv.toml" 'cache-dir = "C:/Users/<you>/.cache/uv"'

Step "5/5 Settings: Advisor (Sonnet works, Opus advises) and marketplace auto-update (backup: settings.json.bak)"
$settingsPath = $null
if (-not $settingsPath) { $settingsPath = Join-Path $HOME ".claude\settings.json" }
if (Test-Path $settingsPath) {
  Copy-Item $settingsPath "$settingsPath.bak" -Force
  $s = [IO.File]::ReadAllText($settingsPath) | ConvertFrom-Json
} else {
  New-Item -ItemType Directory -Force (Split-Path $settingsPath) | Out-Null
  $s = [pscustomobject]@{}
}
$s | Add-Member -NotePropertyName advisorModel -NotePropertyValue "opus" -Force
if (-not $s.extraKnownMarketplaces) { $s | Add-Member -NotePropertyName extraKnownMarketplaces -NotePropertyValue ([pscustomobject]@{}) -Force }
$mk = [pscustomobject]@{ source = [pscustomobject]@{ source = "github"; repo = "richest-branding/claude-skills-marketplace" }; autoUpdate = $true }
if ($s.extraKnownMarketplaces.'my-skills') {
  $s.extraKnownMarketplaces.'my-skills' | Add-Member -NotePropertyName autoUpdate -NotePropertyValue $true -Force
} else {
  $s.extraKnownMarketplaces | Add-Member -NotePropertyName 'my-skills' -NotePropertyValue $mk -Force
}
# Write UTF-8 without a BOM (Windows PowerShell's Set-Content -Encoding utf8 adds one).
[IO.File]::WriteAllText($settingsPath, ($s | ConvertTo-Json -Depth 32), (New-Object Text.UTF8Encoding $false))

Write-Host "`nDone. Restart Claude Code, then run /mcp to sign in to Context7, Apollo, Figma, Firecrawl, Mobbin and the others marked 'Needs authentication'." -ForegroundColor Green
Write-Host "gstack is optional and per-PC: see TOOLKIT.md, section 'gstack'." -ForegroundColor Green
