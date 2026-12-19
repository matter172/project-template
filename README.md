# <Project name>

<New project: follow [SETUP.md](SETUP.md), then delete this line.>

**Name:** <what the name means, one line>

**Pitch:** <who it's for, what it replaces, what it does. 2 to 3 lines.>

**Type:** <portfolio / client / product>. Client and first user: <name>.

## Planned features
Full list: <link to the client's feature issue>.
- <feature>
- Later: <features after the MVP>

## Planned stack
- **<Part>:** <framework, database, hosting>

## Layout
```
<project>/                  the repo
├─ README.md                this file: pitch, features, stack, status
├─ AGENTS.md                rules for AI agents (short version of the rule files)
├─ CLAUDE.md                loads AGENTS.md for Claude Code
├─ SETUP.md                 setup checklist (deleted once set up)
├─ TEMPLATE_VERSION.md      template version, versioning, changelog
├─ ISSUE_TRACKING.md        rules: issues, types, labels, sprints
├─ BRANCH.md                rules: branch flow (GitHub Flow or GitLab Flow)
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

## Status
<YYYY-MM-DD>: <where things stand>.

**Next step:** <issue #N, sprint, branch>.
