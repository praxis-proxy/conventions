# Contributing

Thank you for your interest in contributing! Start by
reading the [development conventions]. Submissions that
do not follow the conventions will be rejected.

[development conventions]: docs/conventions.md

## Getting Started

1. Fork the repository and clone your fork
2. Install pre-commit hooks: `make setup-hooks`
3. Build and test: `make build && make test`
4. Run every gate locally before pushing: `make all`

Requirements are listed in [docs/development.md].

[docs/development.md]: docs/development.md

## Picking Up an Issue

An issue is open for contributors to take once it has
been triaged, meaning it has a milestone and is on a
project board. If you assign yourself to an issue that
hasn't been triaged yet, a bot unassigns you and leaves a
comment pointing to [Picking Up Work]. Ask a maintainer to
triage it first.

[Picking Up Work]: docs/development.md#picking-up-work

## Larger Changes

Features that span multiple PRs, introduce new
architectural patterns, or affect the public interface
go through the [proposal process].

[proposal process]: https://github.com/praxis-proxy/enhancements/blob/main/docs/process.md

## Pull Request Review

Use [standard review] unless your repository has enabled the
[experimental PR] pilot and your change qualifies. During the pilot,
human review can follow merge and must happen before release.
[Graduation] requires a maintainer or Project Lead to review and approve
the whole feature.

[Standard review]: docs/conventions.md#standard-prs
[experimental PR]: docs/conventions.md#experimental-prs
[Graduation]: docs/conventions.md#graduation

## Pull Request Gates

CI enforces these reviewability checks:

- A maximum added lines count of production code (tests, docs, examples excluded)
- Non-empty Why, What, and How sections and a linked issue or relevant GitHub
  Actions job on ready PRs,
  except those opened by Dependabot or Praxis Bot
- A `Signed-off-by`
  trailer on every commit (`git commit -s`)
- Cryptographically signed commits (GPG or SSH)
- Human authorship: commits authored or signed-off by tools are rejected
- Conventional commit subjects (`type(scope): summary`, ≤72 chars)

See the [PR conventions] section for details and override labels.

[PR conventions]: docs/conventions.md#pull-request-conventions
