# Changelog

[![SemVer 2.0.0][📌semver-img]][📌semver] [![Keep-A-Changelog 1.0.0][📗keep-changelog-img]][📗keep-changelog]

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog][📗keep-changelog],
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html),
and [yes][📌major-versions-not-sacred], platform and engine support are part of the [public API][📌semver-breaking].
Please file a bug if you notice a violation of semantic versioning.

[📌semver]: https://semver.org/spec/v2.0.0.html
[📌semver-img]: https://img.shields.io/badge/semver-2.0.0-FFDD67.svg?style=flat
[📌semver-breaking]: https://github.com/semver/semver/issues/716#issuecomment-869336139
[📌major-versions-not-sacred]: https://tom.preston-werner.com/2022/05/23/major-version-numbers-are-not-sacred.html
[📗keep-changelog]: https://keepachangelog.com/en/1.0.0/
[📗keep-changelog-img]: https://img.shields.io/badge/keep--a--changelog-1.0.0-FFDD67.svg?style=flat

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [1.0.31] - 2026-12-24

- TAG: [v1.0.31][1.0.31t]
- COVERAGE: 94.16% -- 1323/1405 lines in 9 files
- BRANCH COVERAGE: 79.71% -- 495/621 branches in 9 files
- 37.25% documented

### Added

- kettle-jem-template-20261214-001 - Templating now adds new template defaults to `patterns` and `license_eye.dependency_licenses` in `.structuredmerge/kettle-jem.yml`, keeps project-added items, and drops only items the template itself removed (tracked under `config_defaults` in `.structuredmerge/kettle-jem.lock`). Empty `.github/FUNDING.yml` platform values (`open_collective`, `ko_fi`, `liberapay`, `buy_me_a_coffee`) are filled from configured funding values; existing values are never overwritten.

### Changed

- [kc] kettle-jem/template: updated 18 project files since the last release:
  - configuration (2)
  - dependencies (13)
  - other (2)
  - workflows (1)

- kettle-jem-template-20261215-001 - Default CI platforms to Linux for projects without a platform selection; macOS and Windows can be enabled in kettle-jem configuration.
- kettle-jem-template-20261216-002 - Duel performance regression guards are now enabled by default for `full`-profile gems (opt out with `workflows.duel: false`), seeding a starter `duel/boot_duel.rb` (`duel_process` using `code:` for Duel 0.4.0+) when no `duel/**/*_duel.rb` benchmarks exist yet; existing projects with custom `duel_process` benchmarks should rename `ruby:` to `code:` for Duel 0.4.0.

### Fixed

- kettle-jem-template-20261216-001 - `README.md` templating removes a stale duplicate `## 🦷 FLOSS Funding` section (with its dangling `OPENCOLLECTIVE-ORGANIZATIONS:END` marker and duplicate `[kettle-readme-backers]` reference) left by kettle-jem 8.0.0, and separates headings glued to a closing HTML tag so they are recognized.
- kettle-jem-template-20261217-001 - Copyright notices (`LICENSE.md` and related files) collapse author name aliases from kettle-jem's packaged defaults even when this project's `.structuredmerge/kettle-jem.yml` predates them, removing duplicate holder lines for the same person.
- kettle-jem-template-20261222-001 - `.gitignore` now ignores `Gemfile.local.lock` unanchored at any depth so local-path Bundler lockfiles in standalone gems and monorepo subgems are not accidentally committed.
- kettle-jem-template-20261223-001 - Ignore Combustion internal application test logs.

## [1.0.30] - 2026-12-15

- TAG: [v1.0.30][1.0.30t]
- COVERAGE: 94.16% -- 1323/1405 lines in 9 files
- BRANCH COVERAGE: 79.71% -- 495/621 branches in 9 files
- 37.25% documented

### Changed

- [kc] kettle-jem/template: updated 14 project files since the last release:
  - dependencies (8)
  - documentation (2)
  - other (4)

- kettle-jem-template-20261212-003 - Update the generated Discord notifier workflow to pin sarisia/actions-status-discord v1.17.0.

### Fixed

- kettle-jem-template-20261212-004 - Refresh the appraisal-root lockfile after templating changes direct sibling wiring so release tooling can find the locked nomono bootstrap gem.

- kettle-jem-template-20261212-005 - Generated `Appraisal.root.gemfile` now declares `gem "nomono"` outside the env-gated direct-sibling block (guarded by `!respond_to?(:generator_only)` and skipped below Ruby 3.2, nomono's own floor), so Bundler keeps nomono registry-locked in `Appraisal.root.gemfile.lock` across rewrites in every env while old-Ruby compatibility lanes can still bundle; previously the first plain-env `bundle` run dropped it and release bootstrap isolation failed with `Cannot isolate Gemfile bootstrap "nomono"`.

- kettle-jem-template-20261212-006 - Generated `Appraisal.root.gemfile` loads `gemfiles/modular/templating.gemfile` under plain Bundler (`bundle check`/`install`/`update`) when `K_JEM_TEMPLATING=true` or `STRUCTUREDMERGE_DEV` is set, not only inside `generator_only`, so unreleased StructuredMerge siblings resolve outside Appraisal generation.

- kettle-jem-template-20261213-001 - `.gitignore` no longer ignores the main `Gemfile.lock`: templating removes legacy `Gemfile.lock`, `/Gemfile.lock`, and `**/Gemfile.lock` rules, because the lockfile must be committed.

- kettle-jem-template-20261213-002 - Direct-sibling Gemfile wiring now covers sibling gems checked out in a directory with a different name (for example the `ruby-openid` gem in `ruby-openid2/`), passing nomono a `subdirs:` map, so the family `*_DEV` variable resolves them locally.

## [1.0.29] - 2026-12-12

- TAG: [v1.0.29][1.0.29t]
- COVERAGE: 94.16% -- 1323/1405 lines in 9 files
- BRANCH COVERAGE: 79.71% -- 495/621 branches in 9 files
- 37.25% documented

### Added

- kettle-jem-template-20261206-002 - New optional `templates.include` / `templates.exclude` config keys layer durable per-project deviations over the template profile's default entries; both are re-applied on every templating run. Typical use: monorepos that lint at the root can exclude member RuboCop configs (`exclude: [.rubocop, .rubocop.yml, .rubocop_rspec.yml]`) without the profile sync restoring them.

### Changed

- [kc] kettle-jem/template: updated 42 project files since the last release:
  - dependencies (34)
  - documentation (2)
  - other (3)
  - workflows (3)

- kettle-jem-template-20261206-001 - The modular templating Gemfile now admits `tree_sitter_language_pack` 2.x
  (default requirements `"< 3", ">= 1.16.2"`, was `"~> 1.16", ">= 1.16.2"`), so bundles resolve the TSLP 2.0 alef-generated native binding; TSLP 2.0 requires Ruby >= 3.3, so older Rubies keep resolving 1.x.
- kettle-jem-template-20261207-001 - Documented the changelog and release policy in `AGENTS.md`: user-facing changes require an `## [Unreleased]` entry in `CHANGELOG.md` in the same PR (added via `bundle exec kettle-changelog --add-unreleased-entry`, the only approved method), purely internal changes need no entry, and no release should be proposed or cut when `## [Unreleased]` is empty.
- kettle-jem-template-20261210-003 - Gated `.github/workflows/platforms.yml` pull requests (macOS and Windows) on branch names (`platforms/*`, `macos/*`, `windows/*`, `feature/release*`) or `Release ` PR titles — matching JRuby and TruffleRuby workflows — and documented the branch conventions in `CONTRIBUTING.md`.

### Fixed

- kettle-jem-template-20261207-002 - Direct-sibling dependency blocks in generated `Gemfile`s indent the nomono bootstrap consistently with the enclosing `if` block; previously only its first line inherited indentation and the rest rendered flush-left, producing `Layout/IndentationConsistency` and `Layout/CommentIndentation` findings.

- kettle-jem-template-20261207-003 - Generated `gemfiles/modular/templating.gemfile` aligns the TSLP requirement branch with the project layout style (indented bodies, aligned `else`/`end`, no space inside hash braces).

- kettle-jem-template-20261207-004 - Generated `gemfiles/modular/style_local.gemfile` no longer ends its `local_gem_requirements` hash with a trailing comma (`Style/TrailingCommaInHashLiteral`).

- kettle-jem-template-20261207-005 - Generated `.simplecov` uses `SimpleCov::Configuration.method_defined?(:cover)`, satisfying RuboCop's `Style/ModuleMemberExistenceCheck`.

- kettle-jem-template-20261209-001 - Materialized every Ruby-series bucket and transitive modular gemfile referenced by static modular loaders (`gemfiles/modular/x_std_libs.gemfile`, `gemfiles/modular/rspec.gemfile`, `gemfiles/modular/runtime_heads.gemfile`, etc.), preventing Dependabot `dependency_file_not_found` errors on static `eval_gemfile` scans.

- kettle-jem-template-20261210-001 - Updated `.github/workflows/perf.yml` to pass HEAD's exact version-file Ruby (`steps.baseline.outputs.head_ruby`) to `setup-ruby-flash`, preventing Duel `c.ruby = :version_file` mismatches from floating minor caches or `mise.toml` task lines.

- kettle-jem-template-20261210-002 - Generated env-switched direct-sibling `eval_nomono_gems` wiring into `Appraisal.root.gemfile` (guarded by `!respond_to?(:generator_only)` so Appraisal2 skips it), allowing Bundler updates on `Appraisal.root.gemfile` to resolve unreleased sibling gems when `<FAMILY>_DEV` is set.

- kettle-jem-template-20261212-001 - License links in generated `LICENSE.md` and `README.md` percent-encode spaces in license file names (e.g. `Apache%20Software%20License%202.0.md`); raw spaces made the link target an invalid URI and crashed `rake yard` via `yard-relative_markdown_links`.

- kettle-jem-template-20261212-002 - The generated gemspec packages the RBS signature at `sig/<entrypoint_require>.rbs`, the path kettle-jem writes it to; gems whose name differs from their entrypoint (e.g. `ruby-openid` -> `openid`) no longer silently drop the signature from the package.

## [1.0.28] - 2026-12-06

- TAG: [v1.0.28][1.0.28t]
- COVERAGE: 93.80% -- 1301/1387 lines in 9 files
- BRANCH COVERAGE: 79.15% -- 482/609 branches in 9 files
- 37.25% documented

### Changed

- [kc] kettle-jem/template: updated 21 project files since the last release:
  - dependencies (11)
  - other (3)
  - workflows (7)

- kettle-jem-template-20261204-002 - Gated the `AGENTS.md` `autoload` loading
  guidance on Ruby `>= 3.2` (and single-threaded CLIs), recommending eager `require_relative` (`require` on `< 1.9.2`) for multi-threaded `< 3.2` or TruffleRuby libraries.

## [1.0.27] - 2026-12-04

- TAG: [v1.0.27][1.0.27t]
- COVERAGE: 93.80% -- 1301/1387 lines in 9 files
- BRANCH COVERAGE: 79.15% -- 482/609 branches in 9 files
- 37.25% documented

### Changed

- [kc] kettle-jem/template: updated 13 project files since the last release:
  - dependencies (10)
  - other (3)

- kettle-jem-template-20261204-001 - Documented the `autoload` library-loading
  convention and the `kettle-jem`-managed `version.rb` `require_relative` exception in `AGENTS.md`.

## [1.0.26] - 2026-12-04

- TAG: [v1.0.26][1.0.26t]
- COVERAGE: 93.80% -- 1301/1387 lines in 9 files
- BRANCH COVERAGE: 79.15% -- 482/609 branches in 9 files
- 37.25% documented

### Changed

- Widen `ast-crispr-markdown-markly` runtime dependency from `~> 7.1, >= 7.1.1` to `>= 7.1.1, < 9` to support StructuredMerge 8.x alongside 7.1.x.

## [1.0.25] - 2026-12-04

- TAG: [v1.0.25][1.0.25t]
- COVERAGE: 93.80% -- 1301/1387 lines in 9 files
- BRANCH COVERAGE: 79.15% -- 482/609 branches in 9 files
- 37.25% documented

### Added

- kettle-jem-template-20261025-001 - Duel performance regression guards: the
  Perf workflow compares each pull request, each push to main, and, on a
  schedule, the last release, and `rake duel` compares local changes, with
  the benchmarks in `duel/`.

### Changed

- [kc] kettle-jem/template: updated 21 project files since the last release:
  - code and tests (1)
  - dependencies (11)
  - documentation (1)
  - other (4)
  - workflows (4)

- kettle-jem-template-20261203-007 - Split non-Linux CI lanes (macOS and
  Windows) out of `.github/workflows/current.yml` into `.github/workflows/platforms.yml`
  (with `fail-fast: false`) so macOS runner starvation does not turn the Current MRI badge red.

## [1.0.24] - 2026-12-03

- TAG: [v1.0.24][1.0.24t]
- COVERAGE: 93.80% -- 1301/1387 lines in 9 files
- BRANCH COVERAGE: 79.15% -- 482/609 branches in 9 files
- 37.25% documented

### Added

- `KeyedEntryUpserter` accepts `merge_legacy: true` to fold matching legacy entries into an existing keyed entry instead of raising.

### Changed

- [kc] kettle-jem/template: updated 23 project files since the last release:
  - configuration (1)
  - dependencies (9)
  - documentation (3)
  - other (8)
  - workflows (2)

- kettle-jem-template-20261203-002 - Updated `CODE_OF_CONDUCT.md` and README
  badges from Contributor Covenant 2.1 to Contributor Covenant 3.0.
- kettle-jem-template-20261203-004 - Development Gemfiles now pass
  `relative_paths: true` to `nomono` (`>= 1.1.20`) so sibling `Gemfile.lock`
  PATH remotes stay relative and checkout-independent.
- kettle-jem-template-20261203-006 - Trimmed generated `AGENTS.md` to ~4k
  characters by removing duplicate sections, a hardcoded local path, and
  IDE-specific tool names.

### Removed

- kettle-jem-template-20261203-005 - Removed retired Tidelift funding links
  and badges; `SECURITY.md` now directs vulnerability reports to GitHub Private
  Vulnerability Reporting.

### Fixed

- `KeyedEntryUpserter.collapse_project_file_updates` now matches and preserves the optional `since the last release` suffix on `[kc]` project-file update summaries so repeated entries consolidate properly on release updates.

## [1.0.23] - 2026-11-28

- TAG: [v1.0.23][1.0.23t]
- COVERAGE: 93.79% -- 1299/1385 lines in 9 files
- BRANCH COVERAGE: 79.08% -- 480/607 branches in 9 files
- 37.25% documented

### Fixed

- `coverage_lines`: strip all `K_RELEASE_*` and `KETTLE_RELEASE_*` release-orchestrator env vars (including `KETTLE_RELEASE_REQUIRE_GITHUB_RELEASE`) from the child `bundle exec kettle-test` environment instead of only `K_RELEASE_CI_WORKFLOWS` and `KETTLE_RELEASE_SKIP_GITHUB_RELEASE`

## [1.0.22] - 2026-11-28

- TAG: [v1.0.22][1.0.22t]
- COVERAGE: 93.72% -- 1298/1385 lines in 9 files
- BRANCH COVERAGE: 78.91% -- 479/607 branches in 9 files
- 37.25% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files since the last release:
  - dependencies (10)

- [kc] kettle-jem/template: updated 7 project files since the last release:
  - code and tests (1)
  - dependencies (4)
  - other (2)

## [1.0.21] - 2026-11-25

- TAG: [v1.0.21][1.0.21t]
- COVERAGE: 93.72% -- 1298/1385 lines in 9 files
- BRANCH COVERAGE: 78.91% -- 479/607 branches in 9 files
- 37.25% documented

### Fixed

- coverage: fail (strict) or warn instead of recording "0.00% -- 0/0 lines in 0 files" when the coverage run tracked no files, which silently hid a misconfigured monorepo root for fourteen releases

## [1.0.20] - 2026-11-18

- TAG: [v1.0.20][1.0.20t]
- COVERAGE: 93.69% -- 1292/1379 lines in 9 files
- BRANCH COVERAGE: 78.77% -- 475/603 branches in 9 files
- 37.25% documented

### Changed

- [kc] kettle-jem/prepare: updated 12 project files:
  - dependencies (12)

- [kc] kettle-jem/template: updated 7 project files:
  - dependencies (3)
  - other (3)
  - workflows (1)

### Fixed

- Adding an entry to a bare scaffolded `CHANGELOG.md` (e.g. from `bundle gem`, with an empty `## [Unreleased]`) now creates the missing `### Section` in Keep a Changelog order instead of raising, for both `EntryAdder` and `KeyedEntryUpserter`.

## [1.0.19] - 2026-11-16

- TAG: [v1.0.19][1.0.19t]
- COVERAGE: 93.63% -- 1264/1350 lines in 8 files
- BRANCH COVERAGE: 78.55% -- 465/592 branches in 8 files
- 36.73% documented

### Fixed

- TransferMerger no longer removes excluded transfer keys from released version sections; pruning is limited to Unreleased (structuredmerge/structuredmerge-ruby#151).

## [1.0.18] - 2026-11-08

- TAG: [v1.0.18][1.0.18t]
- COVERAGE: 93.62% -- 1263/1349 lines in 8 files
- BRANCH COVERAGE: 78.31% -- 462/590 branches in 8 files
- 36.73% documented

### Fixed

- Support slash-separated release dates (e.g. `## 3.14.0 / 2026-07-26`) during release extraction.

## [1.0.17] - 2026-11-08

- TAG: [v1.0.17][1.0.17t]
- COVERAGE: 93.62% -- 1263/1349 lines in 8 files
- BRANCH COVERAGE: 78.31% -- 462/590 branches in 8 files
- 36.73% documented

### Added

- Extract a selected changelog release as structured JSON with `--release` or `--latest`, including matching major and minor version ranges.

### Changed

- [kc] kettle-jem/prepare: updated 11 project files:
  - dependencies (11)

- [kc] kettle-jem/template: updated 5 project files:
  - dependencies (3)
  - other (1)
  - workflows (1)

## [1.0.16] - 2026-11-03

- TAG: [v1.0.16][1.0.16t]
- COVERAGE: 93.68% -- 1185/1265 lines in 7 files
- BRANCH COVERAGE: 77.96% -- 421/540 branches in 7 files
- 36.36% documented

### Added

- `kettle-changelog --release-stats [--file PATH] [--json]` reads the latest released section's coverage, branch coverage and documentation stats back out of a changelog (read-only: no project root, git or network; reads stdin when `--file` is omitted). Only the exact generated line shapes count, `[Unreleased]` and older releases are ignored, and it exits 1 when line coverage is not recorded. Backed by `Kettle::Changelog::ReleaseStats.parse`.

## [1.0.15] - 2026-10-28

- TAG: [v1.0.15][1.0.15t]
- COVERAGE: 93.53% -- 1157/1237 lines in 6 files
- BRANCH COVERAGE: 77.55% -- 411/530 branches in 6 files
- 37.84% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files:
  - configuration (1)
  - dependencies (9)

- [kc] kettle-jem/template: updated 7 project files:
  - dependencies (3)
  - documentation (1)
  - other (2)
  - workflows (1)

## [1.0.14] - 2026-10-25

- TAG: [v1.0.14][1.0.14t]
- COVERAGE: 93.53% -- 1157/1237 lines in 6 files
- BRANCH COVERAGE: 77.55% -- 411/530 branches in 6 files
- 37.84% documented

### Changed

- [kc] kettle-jem/prepare: updated 23 project files:
  - dependencies (23)

- [kc] kettle-jem/template: updated 7 project files:
  - code and tests (1)
  - dependencies (3)
  - documentation (1)
  - other (1)
  - workflows (1)

## [1.0.13] - 2026-10-18

- TAG: [v1.0.13][1.0.13t]
- COVERAGE: 93.53% -- 1157/1237 lines in 6 files
- BRANCH COVERAGE: 77.55% -- 411/530 branches in 6 files
- 37.84% documented

### Fixed

- Coverage failure reports point at the kettle-test log: when the fresh-coverage kettle-test run fails, the raised error names the newest tmp/kettle-test/turbo_tests2-*.log and its rspec summary (N examples, M failures) instead of only the exit status.

## [1.0.12] - 2026-10-16

- TAG: [v1.0.12][1.0.12t]
- COVERAGE: 94.29% -- 1156/1226 lines in 6 files
- BRANCH COVERAGE: 78.14% -- 411/526 branches in 6 files
- 37.84% documented

### Fixed

- --backfill-released-version now builds the compare link from the latest older release section instead of the repository initial commit when an earlier section exists

- update-prep folding real Unreleased entries into a backfilled placeholder section now replaces the historical-notes placeholder instead of merging real entries alongside it

## [1.0.11] - 2026-10-15

- TAG: [v1.0.11][1.0.11t]
- COVERAGE: 94.26% -- 1149/1219 lines in 6 files
- BRANCH COVERAGE: 77.78% -- 406/522 branches in 6 files
- 38.89% documented

### Changed

- [kc] kettle-jem/prepare: updated 4 project files:
  - dependencies (4)

- [kc] kettle-jem/template: updated 1 project file:
  - other (1)

## [1.0.10] - 2026-10-14

- TAG: [v1.0.10][1.0.10t]
- COVERAGE: 94.26% -- 1149/1219 lines in 6 files
- BRANCH COVERAGE: 77.78% -- 406/522 branches in 6 files
- 38.89% documented

### Changed

- Development dependency kettle-test floor raised to >= 2.0.25, which requires rspec-stubbed_env >= 1.0.17 (fixes the seed-dependent 'message expectation ... has already been invoked' CI failure class); the floor is enforced on the direct development declaration rather than only transitively

- [kc] kettle-jem/template: updated 20 project files:
  - configuration (1)
  - dependencies (9)
  - documentation (1)
  - other (1)
  - workflows (8)

- [kc] kettle-jem/prepare: updated 1 project file:
  - dependencies (1)

## [1.0.9] - 2026-10-10

- TAG: [v1.0.9][1.0.9t]
- COVERAGE: 94.26% -- 1149/1219 lines in 6 files
- BRANCH COVERAGE: 77.78% -- 406/522 branches in 6 files
- 38.89% documented

### Changed

- [kc] kettle-jem/prepare: updated 10 project files:
  - dependencies (10)

- [kc] kettle-jem/template: updated 4 project files:
  - dependencies (1)
  - documentation (1)
  - other (1)
  - workflows (1)

### Fixed

- prepare-release (strict coverage): delete the stale Appraisal-generated coverage lockfile (gemfiles/coverage.gemfile.lock) before running the coverage child. That lockfile is a gitignored local artifact that drifts after dependency bumps; a stale pin killed the coverage bundle with an opaque Bundler::GemNotFound (observed: kettle-rb 0.1.16 pinned while 0.1.17 was the only installed/source version). Deleting it mirrors rake appraisal:reset for exactly this lockfile, so the coverage bundle re-resolves fresh from the gemfile.

## [1.0.8] - 2026-09-27

- TAG: [v1.0.8][1.0.8t]
- COVERAGE: 94.37% -- 1139/1207 lines in 6 files
- BRANCH COVERAGE: 77.52% -- 400/516 branches in 6 files
- 38.89% documented

### Added

- kettle-jem-template-20260913-001 - Templating now also surfaces a review
  entry in `dependency_conflicts.resolve` when a direct development
  dependency doesn't support one or more of this project's declared
  `engines:` and has no template-managed modular home (e.g. `sqlite3` on
  `jruby`). Review each entry and pick a resolution per the project's own
  engine support needs.

### Changed

- [kc] kettle-jem/prepare: updated 15 project files:
  - configuration (1)
  - dependencies (14)

- [kc] kettle-jem/template: updated 15 project files:
  - code and tests (1)
  - dependencies (2)
  - other (3)
  - workflows (9)

### Fixed

- Run YARD binstubs through Ruby so release metadata checks work on Windows without Unix executable bits.

## [1.0.7] - 2026-08-30

- TAG: [v1.0.7][1.0.7t]
- COVERAGE: 94.35% -- 1136/1204 lines in 6 files
- BRANCH COVERAGE: 77.73% -- 398/512 branches in 6 files
- 38.89% documented

### Fixed

- Honor the release-provided disposable lockfile when generating strict changelog coverage.

- Use generated coverage bundles for changelog coverage when available, with explicit bundle selection overrides.

## [1.0.6] - 2026-08-29

- TAG: [v1.0.6][1.0.6t]
- COVERAGE: 94.27% -- 1119/1187 lines in 6 files
- BRANCH COVERAGE: 77.31% -- 385/498 branches in 6 files
- 38.89% documented

### Fixed

- Consolidate repeated keyed project-file summaries when updating a prepared release section.

- Consolidate repeated keyed project-file summaries within each published release during changelog reformatting.

## [1.0.5] - 2026-08-28

- TAG: [v1.0.5][1.0.5t]
- COVERAGE: 94.05% -- 1075/1143 lines in 6 files
- BRANCH COVERAGE: 76.95% -- 374/486 branches in 6 files
- 39.39% documented

### Fixed

- Backfill missing release-tag Markdown references only when the matching local Git tag exists.

## [1.0.4] - 2026-08-28

- TAG: [v1.0.4][1.0.4t]
- COVERAGE: 93.96% -- 1058/1126 lines in 6 files
- BRANCH COVERAGE: 76.68% -- 365/476 branches in 6 files
- 37.50% documented

### Changed

- [kc] kettle-jem/prepare: updated 9 project files:
  - configuration (1)
  - dependencies (8)

- [kc] kettle-jem/template: updated 5 project files:
  - configuration (1)
  - dependencies (1)
  - documentation (2)
  - other (1)

## [1.0.3] - 2026-08-25

- TAG: [v1.0.3][1.0.3t]
- COVERAGE: 93.96% -- 1058/1126 lines in 6 files
- BRANCH COVERAGE: 76.68% -- 365/476 branches in 6 files
- 37.50% documented

### Fixed

- Prevent release-target K_CHANGELOG_* overrides from leaking into nested coverage test processes.

## [1.0.2] - 2026-08-12

- TAG: [v1.0.2][1.0.2t]
- COVERAGE: 94.03% -- 1055/1122 lines in 6 files
- BRANCH COVERAGE: 76.79% -- 364/474 branches in 6 files
- 38.71% documented

### Changed

- Add structural [kc]-keyed upserts for maintenance changelog entries.

## [1.0.1] - 2026-08-11

- TAG: [v1.0.1][1.0.1t]
- COVERAGE: 93.56% -- 944/1009 lines in 5 files
- BRANCH COVERAGE: 77.39% -- 332/429 branches in 5 files
- 42.31% documented

### Added

- Expose structural transfer-entry merging for consumers that replay kettle-jem template history without duplicating Markdown traversal.

### Fixed

- Preserve family-local dependency wiring during aggregate coverage runs.

## [1.0.0] - 2026-08-10

- TAG: [v1.0.0][1.0.0t]
- COVERAGE: 93.19% -- 807/866 lines in 4 files
- BRANCH COVERAGE: 78.31% -- 296/378 branches in 4 files
- 47.62% documented

### Added

- kettle-jem-template-20260720-005 - README Support & Community links now
  include RubyForum.
- kettle-jem-template-20260726-001 - Projects now include YARD lint
  configuration and documentation dependencies so documentation issues fail
  before generated docs are refreshed.
- kettle-jem-template-20260727-001 - Spec harness documentation now lists the
  RSpec helpers provided by `kettle-test`.

- Provide a standalone CLI for formatting releases and maintaining CHANGELOG.md files.

- Provide a minimal release bundle for standalone kettle-changelog bootstrapping.

### Changed

- kettle-jem-template-20260716-002 - Gemspecs now ship fewer repository-only
  files, reducing package noise for downstream packagers.
- kettle-jem-template-20260720-002 - Development Gemfiles now use the released
  `tree_sitter_language_pack` gem 1.13.3 or newer by default.
- kettle-jem-template-20260725-002 - Version specs now use `anonymous_loader` to
  cover `version.rb` without redefining constants, or are removed when version
  specs are not managed for the project.
- kettle-jem-template-20260728-001 - Generated Ruby workflows now use clearer
  setup-ruby-flash planning and can prepare appraisal-only jobs without
  installing the main Gemfile bundle.
- kettle-jem-template-20260801-001 - Generated README gem dashboard links now
  use ClickGems instead of BestGems.

### Fixed

- kettle-jem-template-20260720-003 - StructuredMerge Git diff driver config now
  uses the installed `smorg-rb` driver command.
- kettle-jem-template-20260726-002 - Generated version files now document their
  version namespace and constants, reducing warning-only YARD lint output.
- kettle-jem-template-20260726-003 - Coverage upload steps now treat Coveralls,
  QLTY, and Codecov as optional, so provider outages do not fail CI when local
  coverage thresholds still pass.
- kettle-jem-template-20260728-002 - Generated RuboCop configs now ignore the
  same `gemfiles/vendor/bundle` tree as `.gitignore`, so vendored dependency
  installs are not reported as project lint debt.
- kettle-jem-template-20260728-004 - Generated dep-heads workflows now use the
  setup-ruby Bundler install path for direct appraisal Gemfiles, avoiding rv
  lockfile parser failures on Git and path dependencies.
- kettle-jem-template-20260728-005 - VersionGem bootstrap now creates the
  missing canonical version spec when a project only has shim namespace version
  specs.
- kettle-jem-template-20260730-001 - Gemspec package file enumeration now runs
  relative to the gemspec directory, so release package contents stay correct
  even when the gemspec is loaded from another working directory.
- kettle-jem-template-20260801-002 - Generated RSpec helpers now normalize
  managed configuration block bindings structurally, preventing mixed block
  parameter names from producing invalid configuration after a merge.
- kettle-jem-template-20260801-003 - Generated project metadata and
  documentation now normalize configured underscore hostnames to valid
  hyphenated hostnames.
- kettle-jem-template-20260801-004 - Generated organization README logos now
  use GitHub's stable organization avatar endpoint instead of assuming a
  matching Galtzo-hosted asset exists.
- kettle-jem-template-20260802-001 - Devcontainer JSON files now merge as JSONC,
  preserving comments and trailing commas during template updates.

- Run target coverage and documentation commands with the target project bundle.

- Prevent release workflow and GitHub release settings from contaminating target project tests.

- Require kettle-dev 3.0.0 or newer so the standalone executable does not conflict with the legacy kettle-dev changelog executable.

- kettle-jem-template-20260720-004 - MRI-only projects now omit JRuby and
  TruffleRuby workflow jobs.

## [0.1.0] - 2026-08-09

- Initial release

[Unreleased]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.31...HEAD
[1.0.31]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.30...v1.0.31
[1.0.31t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.31
[1.0.30]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.29...v1.0.30
[1.0.30t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.30
[1.0.29]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.28...v1.0.29
[1.0.29t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.29
[1.0.28]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.27...v1.0.28
[1.0.28t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.28
[1.0.27]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.26...v1.0.27
[1.0.27t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.27
[1.0.26]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.25...v1.0.26
[1.0.26t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.26
[1.0.25]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.24...v1.0.25
[1.0.25t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.25
[1.0.24]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.23...v1.0.24
[1.0.24t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.24
[1.0.23]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.22...v1.0.23
[1.0.23t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.23
[1.0.22]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.21...v1.0.22
[1.0.22t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.22
[1.0.21]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.20...v1.0.21
[1.0.21t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.21
[1.0.20]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.19...v1.0.20
[1.0.20t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.20
[1.0.19]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.18...v1.0.19
[1.0.19t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.19
[1.0.18]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.17...v1.0.18
[1.0.18t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.18
[1.0.17]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.16...v1.0.17
[1.0.17t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.17
[1.0.16]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.15...v1.0.16
[1.0.16t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.16
[1.0.15]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.14...v1.0.15
[1.0.15t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.15
[1.0.14]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.13...v1.0.14
[1.0.14t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.14
[1.0.13]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.12...v1.0.13
[1.0.13t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.13
[1.0.12]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.11...v1.0.12
[1.0.12t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.12
[1.0.11]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.10...v1.0.11
[1.0.11t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.11
[1.0.10]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.9...v1.0.10
[1.0.10t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.10
[1.0.9]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.8...v1.0.9
[1.0.9t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.9
[1.0.8]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.7...v1.0.8
[1.0.8t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.8
[1.0.7]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.6...v1.0.7
[1.0.7t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.7
[1.0.6]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.5...v1.0.6
[1.0.6t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.6
[1.0.5]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.4...v1.0.5
[1.0.5t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.5
[1.0.4]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.3...v1.0.4
[1.0.4t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.4
[1.0.3]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.2...v1.0.3
[1.0.3t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.3
[1.0.2]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.1...v1.0.2
[1.0.2t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.2
[1.0.1]: https://github.com/kettle-dev/kettle-changelog/compare/v1.0.0...v1.0.1
[1.0.1t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.1
[1.0.0]: https://github.com/kettle-dev/kettle-changelog/compare/v0.1.0...v1.0.0
[1.0.0t]: https://github.com/kettle-dev/kettle-changelog/releases/tag/v1.0.0
