# frozen_string_literal: true

require "kettle/changelog"

setup do
  releases = (1..40).reverse_each.map do |minor|
    <<~RELEASE
      ## [1.#{minor}.0] - 2026-11-#{format("%<day>02d", day: ((minor % 28) + 1))}

      - TAG: [v1.#{minor}.0][1.#{minor}.0t]

      ### Changed

      - [kc] kettle-jem/template: updated 4 project files since the last release:
        - dependencies (2)
        - workflows (2)

      - [kc] kettle-jem/template: updated 3 project files since the last release:
        - dependencies (1)
        - documentation (2)

      ### Fixed

      - Fixed issue ##{minor} in release 1.#{minor}.0.
    RELEASE
  end.join("\n")

  @changelog = <<~MARKDOWN
    # Changelog

    ## [Unreleased]

    ### Added

    ### Changed

    - kettle-jem-template-20260720-001 - READMEs can now display configured corporate sponsor logos.

    - [kc] kettle-jem/template: updated 5 project files since the last release:
      - dependencies (3)
      - workflows (2)

    ### Fixed

    #{releases}
  MARKDOWN

  @entries = [
    {
      key: "kettle-jem-template-20261203-007",
      section: "### Changed",
      lines: ["- kettle-jem-template-20261203-007 - Split non-Linux CI lanes into platforms.yml."]
    },
    {
      key: "kettle-jem-template-20261203-008",
      section: "### Fixed",
      lines: ["- kettle-jem-template-20261203-008 - Avoid double-counting maintenance entries."]
    }
  ]
end

duel "transfer_merger: apply" do
  Kettle::Changelog::TransferMerger.apply(
    content: @changelog,
    entries: @entries,
    excluded_keys: ["kettle-jem-template-20260720-001"]
  )
end

duel "keyed_entry_upserter: collapse_project_file_updates" do
  Kettle::Changelog::KeyedEntryUpserter.collapse_project_file_updates(@changelog)
end
