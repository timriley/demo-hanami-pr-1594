# frozen_string_literal: true

module TestApp1594
  module Relations
    class Posts < TestApp1594::DB::Relation
      schema :posts, infer: true
    end
  end
end
