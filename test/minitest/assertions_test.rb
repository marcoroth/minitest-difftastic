# frozen_string_literal: true

require "test_helper"

module Minitest
  class TestDifftasticAssertions < Minitest::Test
    include DifftasticTestHelper

    def setup
      super
      config.color = :never
    end

    def test_assert_nil_only_shows_the_diff
      assert_snapshot(failure_message { assert_nil "String" })
    end

    def test_assert_operator_only_shows_the_diff
      assert_snapshot(failure_message { assert_operator 1, :>, 2 })
    end

    def test_assert_predicate_only_shows_the_diff
      assert_snapshot(failure_message { assert_predicate [1], :empty? })
    end

    def test_assert_operator_with_a_predicate_shows_the_predicate_diff
      expected = failure_message { assert_predicate [1], :empty? }

      assert_equal(expected, failure_message { assert_operator [1], :empty? })
    end

    def test_assert_equal_with_no_changes_in_the_compared_values
      expected = { a: { b: { c: { d: { e: { f: ["No changes.", "Shared value", "Another shared value", 1] } } } } } }
      actual = { a: { b: { c: { d: { e: { f: ["No changes.", "Shared value", "Another shared value", 2] } } } } } }

      assert_snapshot(failure_message { assert_equal expected, actual })
    end

    def test_custom_messages_are_kept
      assert_equal("Custom.\nExpected 1 to be nil.", failure_message { assert_nil 1, "Custom" })
      assert_equal("Custom.\nExpected 1 to be > 2.", failure_message { assert_operator 1, :>, 2, "Custom" })
      assert_equal("Custom.\nExpected [1] to be empty?.", failure_message { assert_predicate [1], :empty?, "Custom" })
    end

    def test_passing_assertions
      assert_nil nil
      assert_operator 2, :>, 1
      assert_operator [], :empty?
      assert_predicate [], :empty?
    end

    def test_falls_back_to_the_minitest_message_if_the_diff_fails
      ::Minitest::Difftastic.stub(:default_differ, -> { raise "broken" }) do
        assert_equal("Expected 1 to be nil.", failure_message { assert_nil 1 })
      end
    end
  end
end
