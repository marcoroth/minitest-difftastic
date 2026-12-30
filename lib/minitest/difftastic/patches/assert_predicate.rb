# frozen_string_literal: true

module Difftastic
  module Patches
    module AssertPredicate
      def assert_predicate(object, predicate, msg = nil)
        return super if msg

        assert object.__send__(predicate), message(nil, "") {
          pretty = Difftastic.pretty(object)

          expected = <<~RUBY
            #{pretty}.#{predicate}

            # => true
          RUBY

          actual = <<~RUBY
            #{pretty}.#{predicate}

            # => false
          RUBY

          differ = ::Minitest::Difftastic::Differ.new(syntax_highlight: :on, context: expected.lines.count)

          "\n#{differ.diff_ruby(expected, actual)}"
        }
      rescue StandardError
        super
      end

      Minitest::Assertions.prepend(self)
    end
  end
end
