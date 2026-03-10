# frozen_string_literal: true

module Mesh
  module Api
      module Exchanges
        def schedule_exchange(transaction_id, location_name: nil, address: nil, scheduled_at: nil)
          body = compact_hash(location_name: location_name, address: address, scheduled_at: scheduled_at)
          request(:post, "transactions/#{transaction_id}/exchange", body: body)
        end

        def confirm_exchange(exchange_id)
          request(:patch, "exchanges/#{exchange_id}/confirm", body: {})
        end

        def get_exchange(transaction_id)
          request(:get, "transactions/#{transaction_id}/exchange")
        end
      end
    end
end
