# frozen_string_literal: true

require "test_helper"

$LOAD_PATH.unshift File.expand_path("../../examples", __dir__)

Dir[File.expand_path("../../examples/assert_*.rb", __dir__)].each { |file| require file }

module Minitest
  class TestDifftasticExamples < Minitest::Test
    include DifftasticTestHelper

    examples = Minitest::Runnable.runnables.select { |runnable| runnable.name.to_s.start_with?("Examples::") }

    examples.each do |example|
      # The examples are supposed to fail, so they can't run as regular tests.
      Minitest::Runnable.runnables.delete(example)

      example.methods_matching(/\Atest_/).each do |name|
        define_method(name) do
          config.color = :always

          assert_snapshot(failure_message { example.new(name).public_send(name) })
        end
      end
    end
  end
end
