# frozen_string_literal: true

require "hanami"

require "cogger"
require "cogger/formatters/detail"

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
