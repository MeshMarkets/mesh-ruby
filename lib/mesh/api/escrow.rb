# frozen_string_literal: true

module Mesh
  module Api
      module Escrow
        def create_payment_intent(transaction_id)
          request(:post, "escrow/create-payment-intent", body: { transaction_id: transaction_id })
        end

        def release_escrow(transaction_id)
          request(:post, "escrow/release/#{transaction_id}", body: {})
        end
      end
    end
end
