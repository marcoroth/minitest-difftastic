# frozen_string_literal: true

module Difftastic
  module Patches
    module AssertOperator
      def assert_operator(object1, operator, object2 = Minitest::Assertions::UNDEFINED, msg = nil)
        return super if msg || Minitest::Assertions::UNDEFINED.equal?(object2)

        assert object1.__send__(operator, object2), message(nil, "") {
          differ = ::Minitest::Difftastic::Differ.new(right_label: "to be #{operator}")

          "\n#{differ.diff_objects(object1, object2)}"
        }
      rescue StandardError
        super
      end

      Minitest::Assertions.prepend(self)
    end
  end
end
