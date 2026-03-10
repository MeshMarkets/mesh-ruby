# frozen_string_literal: true

module Mesh
  module Api
      module Transactions
        def list_transactions_as_buyer(limit: 20, offset: 0, status: nil)
          params = compact_hash(limit: limit, offset: offset, status: status)
          request(:get, "transactions/my/buyer", params: params)
        end

        def list_transactions_as_seller(limit: 20, offset: 0, status: nil)
          params = compact_hash(limit: limit, offset: offset, status: status)
          request(:get, "transactions/my/seller", params: params)
        end

        def get_transaction(id)
          request(:get, "transactions/#{id}")
        end
      end
    end
end
