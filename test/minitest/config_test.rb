# frozen_string_literal: true

require "test_helper"

module Minitest
  class TestDifftasticConfig < Minitest::Test
    include DifftasticTestHelper

    def test_color_is_on_by_default
      config.color = nil

      with_stdout(tty: false, no_color: nil) { assert_predicate config, :color? }
      with_stdout(tty: false, no_color: "") { assert_predicate config, :color? }
    end

    def test_no_color_turns_colors_off_by_default
      config.color = nil

      with_stdout(tty: true, no_color: "1") do
        refute_predicate config, :color?
        refute_colored { assert_equal 1, 2 }
      end
    end

    def test_color_always_ignores_no_color
      config.color = :always

      with_stdout(tty: false, no_color: "1") do
        assert_predicate config, :color?
        assert_includes(failure_message { assert_equal 1, 2 }, "\e[")
      end
    end

    def test_color_never
      config.color = :never

      refute_colored { assert_equal 1, 2 }
      refute_colored { assert_equal "a\nb", "a\nc" }
      refute_colored { assert_nil 1 }
      refute_colored { assert_operator 1, :>, 2 }
      refute_colored { assert_predicate [1], :empty? }
    end

    def test_color_never_keeps_the_labels
      config.color = :never

      assert_snapshot(failure_message { assert_equal 1, 2 })
    end

    def test_color_auto
      config.color = :auto

      with_stdout(tty: true, no_color: nil) { assert_predicate config, :color? }
      with_stdout(tty: false, no_color: nil) { refute_predicate config, :color? }
      with_stdout(tty: true, no_color: "1") { refute_predicate config, :color? }
    end

    def test_color_with_an_invalid_value
      error = assert_raises(ArgumentError) { config.color = :sometimes }

      assert_equal "color must be one of :always, :never, :auto, got :sometimes", error.message
    end

    def test_context
      expected = ("a".."i").to_h { |letter| [:"long_key_name_#{letter}", "value"] }
      actual = expected.merge(long_key_name_i: "other")

      config.color = :never

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "context_default")

      config.context = 100

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "context_100")
    end

    def test_max_items
      expected = ("a".."z").to_h { |letter| [:"long_key_name_#{letter}", "value"] }
      actual = expected.merge(long_key_name_b: "other")

      config.color = :never
      config.context = 100

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "max_items_default")

      config.max_items = 100

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "max_items_100")
    end

    def test_max_depth
      expected = { id: 1, a: { b: { c: { d: { e: { f: "deep" } } } } } }
      actual = expected.merge(id: 2)

      config.color = :never
      config.context = 100

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "max_depth_default")

      config.max_depth = 20

      assert_snapshot(failure_message { assert_equal expected, actual }, name: "max_depth_20")
    end

    private

    def refute_colored(&)
      refute_includes failure_message(&), "\e["
    end

    def with_stdout(tty:, no_color:)
      original_stdout = $stdout
      original_no_color = ENV.fetch("NO_COLOR", nil)

      $stdout = StringIO.new.tap { |io| io.define_singleton_method(:tty?) { tty } }
      ENV["NO_COLOR"] = no_color

      yield
    ensure
      $stdout = original_stdout
      ENV["NO_COLOR"] = original_no_color
    end
  end
end
