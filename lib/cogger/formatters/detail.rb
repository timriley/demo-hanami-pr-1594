# frozen_string_literal: true

module Cogger
  module Formatters
    # Cogger formatter to display status emoji and structured log fields in [key=value] format,
    # combining aspects of the built-in Simple, Color and Property formatters.
    class Detail < Cogger::Formatters::Color
      TEMPLATE = "%<emoji:dynamic>s <dynamic>[%<id>s]</dynamic> %<message:dynamic>s"

      def initialize(template = TEMPLATE, ...)
        super
      end

      def call(*input)
        # Extract and sanitize the log entry, resolving any tagged context
        *, entry = input
        attributes = sanitize entry, :tagged

        # Format the base output: emoji, app id, tags, and message
        base = format(parse(attributes[:level]), attributes).strip

        # Append remaining structured fields as [key=value]
        fields = attributes.reject { |k, _| %i[id level at message tags emoji].include?(k) }
        extras = fields.map { |k, v| "[#{k}=#{v}]" }.join(" ")

        # Create full log line from base and extras
        base + (extras.empty? ? "" : " #{extras}") + NEW_LINE
      end
    end
  end
end
