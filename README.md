# my-skills marketplace

A Claude plugin marketplace for skill repos that don't ship their own `.claude-plugin/marketplace.json`.
Each plugin points at the author's GitHub repo, so the skills always come from the original source.

Add it once:

```
/plugin marketplace add <your-github-username>/claude-skills-marketplace
```

Then turn on auto-update for it under `/plugin` → Marketplaces.
