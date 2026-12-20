# <Project name>

<New project: follow [SETUP.md](SETUP.md), then delete this line.>

**Name:** <what the name means, one line>

**Pitch:** <who it's for, what it replaces, what it does. 2 to 3 lines.>

Setup choices (template version, branches, tags, release type, design tool): [project.yml](project.yml).

Features: [FEATURES.md](FEATURES.md). Stack: [STACK.md](STACK.md).

## Layout
```
<project>/                  the repo
├─ README.md                this file: name, pitch
├─ FEATURES.md              features implemented or in progress
├─ STACK.md                 stack in use
├─ AGENTS.md                rules for AI agents (short version of the rule files)
├─ CLAUDE.md                loads AGENTS.md for Claude Code
├─ SETUP.md                 setup checklist (deleted once set up)
├─ project.yml              setup choices: template version, release, design tool (or none)
├─ TEMPLATE_VERSION.md      template versioning and changelog
├─ ISSUE_TRACKING.md        rules: issues, types, labels, sprints
├─ BRANCH.md                rules: branches (single, 2 or 3 branch), protection, going live
├─ COMMIT.md                rules: commits, PRs, versioning, release
├─ TESTING.md               rules: test levels, tools, CI
├─ DESIGN.md                rules: design file and design stories
├─ DOCUMENTATION.md         rules: which doc holds what
├─ .gitignore               ignores .temp/, .env, design PNGs, E2E recordings
├─ .gitattributes           keeps shell scripts LF
├─ .temp/                   drafts of epics, stories, issues (never committed)
├─ .github/                 issue templates (epic, story, bug, chore, design, feedback), PR template, CI, release, dependabot
├─ scripts/labels.sh        creates the label set
├─ scripts/protect-branches.sh  protects main (and staging / production) per project.yml
├─ scripts/check-setup.sh   checks setup is complete (CI runs it)
├─ <design file>            all design work, research included (none if design_tool is none)
├─ <source folder>          the code
└─ <test folder>            unit + integration; E2E flows beside it
```
