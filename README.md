# <Project name>

<New project: follow [SETUP.md](SETUP.md), then delete this line.>

**Name:** <what the name means, one line>

**Pitch:** <who it's for, what it replaces, what it does. 2 to 3 lines.>

**Release:** <single branch / 2 branch / 3 branch>, <single / manifest> tags. See [BRANCH.md](BRANCH.md) and [COMMIT.md](COMMIT.md).

Features: [FEATURES.md](FEATURES.md). Stack: [STACK.md](STACK.md).

## Layout
```
<project>/                  the repo
├─ README.md                this file: name, pitch, release
├─ FEATURES.md              features implemented or in progress
├─ STACK.md                 stack in use
├─ AGENTS.md                rules for AI agents (short version of the rule files)
├─ CLAUDE.md                loads AGENTS.md for Claude Code
├─ SETUP.md                 setup checklist (deleted once set up)
├─ TEMPLATE_VERSION.md      template version, versioning, changelog
├─ ISSUE_TRACKING.md        rules: issues, types, labels, sprints
├─ BRANCH.md                rules: branches (single, 2 or 3 branch)
├─ COMMIT.md                rules: commits, PRs, versioning, release
├─ TESTING.md               rules: test levels, tools, CI
├─ DESIGN.md                rules: design file and design stories
├─ DOCUMENTATION.md         rules: which doc holds what
├─ .gitignore               ignores .temp/
├─ .temp/                   drafts of epics, stories, issues (never committed)
├─ .github/                 issue templates, PR template, CI, release
├─ scripts/labels.sh        creates the label set
├─ <design file>            all design work, research included
├─ <source folder>          the code
└─ <test folder>            unit + integration; E2E flows beside it
```
