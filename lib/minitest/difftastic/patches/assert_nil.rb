# frozen_string_literal: true

module Difftastic
  module Patches
    module AssertNil
      def assert_nil(obj, msg = nil)
        return super if msg

        assert obj.nil?, message(nil, "") {
          "\n#{::Minitest::Difftastic.default_differ.diff_objects(nil, obj)}"
        }
      rescue StandardError
        super
      end

      Minitest::Assertions.prepend(self)
    end
  end
end
