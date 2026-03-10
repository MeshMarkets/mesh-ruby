# frozen_string_literal: true

module Mesh
  module Api
    module Health
      def get_health
        request(:get, "health")
      end
    end
  end
end
