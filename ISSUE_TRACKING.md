# Issue tracking

GitHub Issues only, no GitHub Projects.

## Issues
- **Epics:** one parent issue per feature area, type Feature, label `epic`, title in UPPERCASE ("LOGGING"). Stories attach as sub-issues so the epic shows progress. Epics never go into sprints.
- **Stories:** one issue each, type Feature, label `story`, title as a lowercase user story ("as a <user>, i can ..."), with Acceptance criteria and Tests checklists.
- **Bugs:** type Bug, label `bug`, title naming the problem. Can attach to an epic as a sub-issue and go into a sprint like a story. The fix starts with a failing test (see [TESTING.md](TESTING.md)).
- **Chores:** type Task, label `chore` (setup, tooling, upkeep).
- **Design:** type Task, label `design`; stories link to it with `Design: #N`.
- **Drafts:** written in `.temp/` first, never committed.

## Types, labels and priority
- **Types:** GitHub's issue types, Feature / Bug / Task, set on every issue.
- **Labels:** only `epic`, `story`, `bug`, `chore`, `design`. Created by `scripts/labels.sh`. No status labels: a linked branch or PR shows work in progress; GitHub's "Blocked by" relationship shows a block (a comment if the blocker is outside GitHub).
- **Priority:** GitHub's Priority field (Urgent / High / Medium / Low) on every epic and story.

## Sprints
- **Backlog:** open stories with no milestone, ordered by Priority. Versions are not labels: a release holds whatever is merged when it's cut (see [COMMIT.md](COMMIT.md)).
- **Sprints:** 1-week milestones (`Sprint 1`, `Sprint 2`, ...), Monday start.
- **Done:** PR merged and issue closed.
- **End of sprint:** demo to the client, file feedback as new issues.
