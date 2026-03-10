# frozen_string_literal: true

module Mesh
  module Api
      module Reviews
        def create_review(transaction_id, rating:, comment: nil)
          body = compact_hash(rating: rating, comment: comment)
          request(:post, "transactions/#{transaction_id}/reviews", body: body)
        end

        def list_reviews_for_transaction(transaction_id)
          request(:get, "transactions/#{transaction_id}/reviews")
        end

        def list_reviews_for_user(user_id, limit: 20, offset: 0)
          request(:get, "users/#{user_id}/reviews", params: { limit: limit, offset: offset })
        end
      end
    end
end
