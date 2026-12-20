# Changelog

Notes for earlier releases are on the [GitHub Releases] page.

## [Unreleased]

### Changed

- The template no longer assigns PRs automatically. Repositories can still
  call `pr-assignees.yaml` explicitly.
- Workflows now request GitHub App tokens for the current repository with
  explicit permissions for each job.
- The optional meta-lint job uses updated lint tools and verifies the
  downloaded archives. Set the repository variable `ENABLE_META_LINT` to
  `true` to run it in CI.
- Rust builds default to 1.100.1. CI installs one dated nightly for rustfmt.
  The lint action reports the installed toolchain in its `nightly` output.
  Its unused `nightly-toolchain` installer SHA input is deprecated.
- The template workspace declares Tokio 1.54.2 for new crates.
- Local kind clusters use Gateway API v1.7.0 and MetalLB v0.16.2 by
  default. Setup waits for both MetalLB rollouts before applying the pool.

### Removed

- PR conventions no longer check the pull request description. When updating
  the workflow pin, remove `description-team-bypass` and `bypass-teams` from
  callers and drop `pr-description-check` from required status checks.

### Fixed

- Reusable Rust workflows load actions from the same revision as the
  workflow. The MSRV check uses the declared minimum patch even when
  the caller has a newer toolchain file.

[GitHub Releases]: https://github.com/praxis-proxy/conventions/releases
[Unreleased]: https://github.com/praxis-proxy/conventions/compare/v0.8.0...HEAD
