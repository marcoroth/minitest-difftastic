# frozen_string_literal: true

module Minitest::Difftastic
  class Differ < ::Difftastic::Differ
    def initialize(left_label: "Expected", right_label: "Actual", syntax_highlight: :off, context: Config.context)
      super(
        color: Config.color? ? :always : :never,
        tab_width: 2,
        width: Config.width,
        syntax_highlight: syntax_highlight,
        left_label: left_label,
        right_label: right_label,
        context: context,
        max_depth: Config.max_depth,
        max_items: Config.max_items
      )
    end

    def diff_strings(...)
      return super if Config.color?

      labels, *lines = super.lines

      [::Difftastic::ANSI.strip_formatting(labels), *lines].join
    end
  end
end
