# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path("../lib", __dir__)

require "minitest/difftastic"
require "minitest/autorun"
require "minitest/difftastic_plugin"
require "minitest/mock"
require "insta/minitest"

module DifftasticTestHelper
  def setup
    options = %i[color context max_depth max_items width]
    @original_config = options.to_h { |option| [option, config.public_send(option)] }

    config.width = 80
  end

  def teardown
    @original_config.each { |option, value| config.public_send(:"#{option}=", value) }
  end

  def config
    ::Minitest::Difftastic::Config
  end

  def failure_message(&)
    assert_raises(Minitest::Assertion, &).message
  end
end
