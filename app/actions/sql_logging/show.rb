# frozen_string_literal: true

module TestApp1594
  module Actions
    module SqlLogging
      class Show < TestApp1594::Action
        include Deps["relations.posts"]

        def handle(request, response)
          posts_count = posts.count
          if posts_count >= 3
            posts.delete
            posts_count = 0
          end

          posts.insert(title: "Test post #{posts_count + 1}")
        end
      end
    end
  end
end
