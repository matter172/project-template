# Testing

## Levels
| Level | Covers | Tool | Runs |
|---|---|---|---|
| Unit | Logic | <Jest, pytest...> | Every PR (CI) |
| Integration | Data, API | <tool> | Every PR (CI) |
| E2E | User flows through the screens | <Playwright, Maestro...> | Locally for each story (recorded); every release (`release.yml`) |

Commands: `<typecheck>`, `<lint>`, `<unit + integration>`, `<e2e>`, `<e2e with recording>`.

## Rules
- Every story ships with tests for its acceptance criteria (the story's Tests checklist), plus an E2E flow if it has a screen.
- Every bug fix starts with a failing test.
- CI (`.github/workflows/ci.yml`) runs typecheck, lint, unit and integration on each PR and blocks merge on failure.
- **Local E2E recording:** a story with a screen runs its E2E flow locally with automated screen recording on (<Playwright `video: 'on'`, `maestro record`...>). Attach the recording to the PR. Recordings are not committed.
- E2E runs again when a release is cut and attaches artifacts (build, recordings) to the GitHub Release.
- Tests live in `<test folder>`; E2E flows beside it.
