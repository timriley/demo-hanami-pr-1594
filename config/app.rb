# frozen_string_literal: true

require "hanami"

require "cogger"
require "cogger/formatters/detail"

# Require a pretend third-party gem with a standalone context subclass.
#
# Run bin/dev and then hit http://localhost:2300/standalone_view_context to see its methods.
require "fancy_view_gem/context"

module TestApp1594
  class App < Hanami::App
    config.logger = Cogger.new(
      id: "test_app_1594",
      formatter: (
        if Hanami.env == :production
          Cogger::Formatters::JSON.new
        else
          Cogger::Formatters::Detail.new
        end
      )
    )
  end
end
