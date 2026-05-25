# frozen_string_literal: true

module TestApp1594
  module Views
    module ViewContext
      class Show < TestApp1594::View
        expose :integrated_class_methods do
          Views::Context.methods - Object.methods
        end

        expose :integrated_instance_methods do
          Views::Context.instance_methods - Object.instance_methods
        end

        expose :standalone_class_methods do
          FancyViewGem::Context.methods - Object.methods
        end

        expose :standalone_instance_methods do
          FancyViewGem::Context.instance_methods - Object.instance_methods
        end
      end
    end
  end
end
