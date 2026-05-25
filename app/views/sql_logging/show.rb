# frozen_string_literal: true

module TestApp1594
  module Views
    module SqlLogging
      class Show < TestApp1594::View
        include Deps["relations.posts"]

        expose :posts do
          posts.to_a
        end
      end
    end
  end
end
