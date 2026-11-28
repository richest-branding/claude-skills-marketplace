---
name: skill-router
description: Finds the best skill for a task. Use when the user asks "which skill should I use", "what skill is best for this", "is there a skill for X", "help me pick a skill", or starts a task (design a page, add animation, write content, check security, improve performance, redesign, generate images, build a component) without naming a skill. Also use when the user does not know what tools are available, or when no installed skill fits and new ones must be searched for on skills.sh.
---

# Skill Router

Route a task to the right installed skill. If nothing fits, search for a new one.

## Procedure

1. **Classify the task** using the routing table below.
2. **Name the chosen skill out loud**, say why in one line, then read its
   `SKILL.md` from `~/.agents/skills/<name>/SKILL.md` and follow it.
3. **If two skills overlap**, pick using the tie-breakers section, do not run both.
4. **If nothing fits**, say so plainly and run `npx skills find <keyword>`.
   Show the user the top 3 results with install counts and let them choose.
   Never invent a skill name that is not in the table or the search output.
5. **If the user's project cannot use the skill** (e.g. a React Native skill on
   a web project), say so instead of using it.

## Routing table

### Building new UI
| Task | Skill |
|---|---|
| Whole new page/landing page from scratch | `design-taste-frontend` |
| New page, want strong typographic direction | `frontend-design` |
| Need a design token / brand system first | `ui-ux-pro-max` |
| Plan the UX before any code | `impeccable` (shape) |
| Build several versions and compare live | `prototype` |
| Match a specific reference image | `image-to-code` |

### Changing existing UI
| Task | Skill |
|---|---|
| Improve one block/section, keep the rest | `impeccable` (polish, layout, typeset) |
| Full redesign of an existing site | `redesign-existing-projects` |
| Make it bolder / quieter / simpler | `impeccable` (bolder, quieter, distill) |
| Fix spacing and hierarchy only | `impeccable` (layout) |
| Fix fonts and type scale only | `impeccable` (typeset) |
| Add or fix colour | `impeccable` (colorize) |
| It looks "AI-generated", remove the tells | `impeccable` (detector) or `high-end-visual-design` |

### Visual style direction
| Wanted look | Skill |
|---|---|
| Expensive / agency-grade | `high-end-visual-design` |
| Clean, editorial, calm | `minimalist-ui` |
| Raw, Swiss, technical, brutalist | `industrial-brutalist-ui` |
| Apple-like depth and materials | `apple-design` |

### Animation and motion
| Task | Skill |
|---|---|
| Add an animation from scratch (React) | `animate` |
| Using framer-motion / Motion | `motion-framer` |
| Using GSAP, basics | `gsap-core` |
| GSAP sequences | `gsap-timeline` |
| Animate on scroll | `gsap-scrolltrigger` |
| GSAP inside React | `gsap-react` |
| GSAP plugins (Flip, Draggable, SplitText, ScrollSmoother) | `gsap-plugins` |
| Animation is janky / low FPS | `gsap-performance` |
| Review existing animations strictly | `review-animations` |
| Audit all motion in the codebase, get a plan | `improve-animations` |
| Find what is missing motion | `find-animation-opportunities` |
| User cannot name the effect they want | `animation-vocabulary` |
| Page/route transitions in React | `vercel-react-best-practices` + `motion-framer` |

### Performance and code quality
| Task | Skill |
|---|---|
| React/Next.js slow, re-renders, bundle size | `vercel-react-best-practices` |
| Animation performance specifically | `gsap-performance` |
| UI perf diagnosis in the browser | `impeccable` (optimize) |
| Output keeps getting truncated/placeholdered | `full-output-enforcement` |

### Review, audit, accessibility
| Task | Skill |
|---|---|
| Design review with scoring | `impeccable` (critique) |
| Accessibility, responsive, perf checks | `impeccable` (audit) |
| Production-readiness, errors, edge cases, i18n | `impeccable` (harden) |
| Annotate a live page in the browser | `agentation` / `agentation-self-driving` |

### Content and copy
| Task | Skill |
|---|---|
| Button labels, error messages, microcopy | `impeccable` (clarify) |
| Onboarding / empty states copy | `impeccable` (onboard) |
| Long-form writing, docs, marketing copy | **not installed** → `npx skills find writing` |

### Images and brand assets
| Task | Skill |
|---|---|
| Website design reference images | `imagegen-frontend-web` |
| Mobile app screen concepts | `imagegen-frontend-mobile` |
| Logo, brand board, identity deck | `brandkit` |
| Export a portable DESIGN.md | `stitch-design-taste` or `impeccable` (document) |

### Choosing libraries
| Task | Skill |
|---|---|
| Which library for charts/OTP/DnD/toasts/etc. | `pick-ui-library` |
| Toast notifications with Sonner | `ask-sonner` |
| Pre-built animated component libraries | `pick-ui-library` |

### Other stacks (only if the project actually uses them)
| Task | Skill |
|---|---|
| React Native / Expo mobile app | `vercel-react-native-skills` |
| Convex backend component | `convex-create-component` |
| Vue / Svelte + GSAP | `gsap-frameworks` |

### Gaps — nothing installed covers these
Say so honestly, then search:
| Task | Command |
|---|---|
| Security review / vulnerabilities | `npx skills find security` |
| Testing, Playwright, e2e | `npx skills find testing` |
| SEO | `npx skills find seo` |
| Databases, SQL | `npx skills find database` |
| CI/CD, Docker, deployment | `npx skills find deploy` |
| Content writing | `npx skills find writing` |

## Tie-breakers

- **`impeccable` vs `design-taste-frontend`** — `impeccable` for changing what
  already exists (it has 22 targeted commands). `design-taste-frontend` for
  creating something new.
- **`redesign-existing-projects` vs `impeccable polish`** — `redesign` for a
  whole-site overhaul, `polish` for one page or block.
- **`animate` vs `motion-framer` vs `gsap-*`** — `animate` decides *whether and
  how* to animate; the others are library-specific *implementation*. For a new
  animation, `animate` first, then the library skill.
- **`review-animations` vs `improve-animations`** — `review` judges a specific
  diff or component; `improve` surveys the whole codebase and writes a plan.
- **Visual style skills are mutually exclusive.** Never combine
  `minimalist-ui`, `industrial-brutalist-ui`, and `high-end-visual-design`.
- **`find-skills` vs this skill** — `find-skills` searches the internet for new
  skills to install. This skill picks from what is already installed, and only
  falls back to searching.

## Rules

- Prefer read-only skills when the user only wants an opinion:
  `review-animations`, `improve-animations`, `find-animation-opportunities`,
  `pick-ui-library`, `impeccable` (critique/audit).
- `pick-ui-library`, `prototype`, and `review-animations` are manual-invoke
  only; they will not fire on their own, so call them explicitly.
- Check the project's stack before recommending. Read `package.json` if unsure.
- Full human-facing reference lives at `~/.agents/AI-TOOLKIT.md`.
