# frontend-ui-ux plugin

A Claude Code plugin for frontend design work. One orchestrator skill picks the right builder agent, then a guardian and a QA agent check the result. Reference files hold the brand tokens, spacing, motion rules, inspiration and bad examples.

## Install

From the folder that contains `frontend-ui-ux/`:

```
claude --plugin-dir ./frontend-ui-ux
```

Validate it:

```
claude plugin validate ./frontend-ui-ux
```

## Agents

| Agent | Role | Model | Effort |
|---|---|---|---|
| `bad-example-guardian` | Reviews work against bad-examples and copy rules and fixes violations. Records new bad examples when you say something is bad. | claude-sonnet-5-5 | high |
| `builder-3d` | 3D sites and elements (three.js, WebGL, R3F, Spline, 3D scroll) | claude-opus-5-5 | high |
| `builder-2d` | Static 2D layout, components, simple animation (GSAP basics, reveals, hover) | claude-sonnet-5-5 | high |
| `builder-2d-svg` | Complex 2D animation (SVG drawing and morphing, heavy timelines) | claude-sonnet-5-5 | xhigh |
| `qa-responsive` | Playwright tests at 1920x1080, 1366x768, 1440x900, 768x1024, 390x844 and a short laptop. Reports only. | claude-sonnet-5-5 | high |

The skill `frontend-orchestrator` activates on any frontend request and runs the workflow.

## Workflow

```
request
  -> frontend-orchestrator (classify, state brand mode: EXISTING or NEW)
       -> builder-3d | builder-2d | builder-2d-svg   (parallel if the parts are independent)
            (builder-2d returns "needs builder-2d-svg" when animation is complex)
       -> bad-example-guardian  (Job A: review and fix)
       -> qa-responsive         (report) --issues--> builder  (max 2 loops)
       -> final summary: built, agents run, QA table, fixes, open issues

user says "that is bad / ugly / wrong"
  -> bad-example-guardian (Job B: append to references/bad-examples.md)
```

## What is provisional

Some measurements are unconfirmed and are labelled "provisional" in `references/INDEX.md`: Aurix Lab's serif accent font, the Merch Express font and desktop sizes, the CPC cream colour and hero title size, every spacing scale marked "proposed", and inspiration effects marked "unverified". Treat them as guidance until the team confirms them.

The references use the newer "(1)" versions of the four audit and token files (with team feedback), saved under their plain names.

## Git repo

Repo: https://github.com/AhnafH17/frontend-ui-ux-plugin (public). Only the bad-example guardian pushes, and only `references/bad-examples.md`, through `scripts/push-bad-examples.sh`. The script uses the AhnafH17 login from the GitHub CLI for that one push and never switches the active account. It needs a git clone of this repo (use `claude --plugin-dir` on the clone) and `gh auth login` as AhnafH17. On an installed copy with no `.git`, the entry is saved locally and the guardian reports SKIPPED. Builders and QA never run git.

## Playwright requirement

`qa-responsive` uses the Playwright MCP server declared in `.mcp.json` (`npx @playwright/mcp@latest`). You need Node.js and npx. On first run, install the browsers:

```
npx playwright install
```

The MCP tool prefix depends on how the plugin is loaded. Plugin-provided servers are normally named `mcp__plugin_frontend-ui-ux_playwright__*`; the agent file lists both `mcp__playwright__*` and that plugin prefix. Confirm the exact prefix with `/mcp` once the plugin is loaded, and edit the `tools` line of `agents/qa-responsive.md` if it differs.

## Humanizer skill

Copy rules call for the `humanizer` skill (blader/humanizer). If it is not installed, the agents apply the plain rules in `references/copy-and-writing-rules.md` directly.
