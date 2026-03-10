# frozen_string_literal: true

module Mesh
  module Api
      module Offers
        def submit_offer(listing_id, offer_price, message: nil)
          body = compact_hash(listing_id: listing_id, offer_price: offer_price, message: message)
          request(:post, "offers", body: body)
        end

        def accept_offer(id)
          request(:post, "offers/#{id}/accept", body: {})
        end

        def reject_offer(id)
          request(:post, "offers/#{id}/reject", body: {})
        end

        def withdraw_offer(id)
          request(:post, "offers/#{id}/withdraw", body: {})
        end

        def list_my_offers_as_buyer(limit: 20, offset: 0)
          request(:get, "offers/my/buyer", params: { limit: limit, offset: offset })
        end

        def list_offers_for_listing(listing_id)
          request(:get, "offers/listing/#{listing_id}")
        end

        def get_offer(id)
          request(:get, "offers/#{id}")
        end
    end
  end
end
