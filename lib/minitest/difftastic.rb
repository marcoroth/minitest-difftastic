# frozen_string_literal: true

require "difftastic"

require "minitest/difftastic/version"
require "minitest/difftastic/config"
require "minitest/difftastic/differ"

module Minitest::Difftastic
  def self.configure
    yield Config
  end

  def self.default_differ
    Differ.new
  end

  def self.string_differ
    Differ.new(left_label: "Expected (String)", right_label: "Actual (String)")
  end
end
