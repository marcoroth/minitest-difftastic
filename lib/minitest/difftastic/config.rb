# frozen_string_literal: true

module Minitest::Difftastic
  class Config
    COLORS = %i[always never auto].freeze

    class << self
      attr_accessor :width, :context, :max_depth, :max_items
      attr_reader :color

      def color=(value)
        unless value.nil? || COLORS.include?(value)
          raise ArgumentError, "color must be one of #{COLORS.map(&:inspect).join(", ")}, got #{value.inspect}"
        end

        @color = value
      end

      def color?
        case color
        when :always then true
        when :never then false
        when :auto then !no_color? && $stdout.tty?
        else !no_color?
        end
      end

      private

      def no_color?
        !ENV["NO_COLOR"].to_s.empty?
      end
    end
  end
end
