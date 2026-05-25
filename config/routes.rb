# frozen_string_literal: true

module TestApp1594
  class Routes < Hanami::Routes
    # Add your routes here. See https://guides.hanamirb.org/routing/overview/ for details.

    get "/view_context", to: "view_context.show"
    get "/sql_logging", to: "sql_logging.show"
  end
end
