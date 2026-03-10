# frozen_string_literal: true

module Mesh
  module Api
    module Listings
        def list_listings(limit: 20, offset: 0, status: nil, seller_id: nil)
          params = compact_hash(limit: limit, offset: offset, status: status, sellerId: seller_id)
          request(:get, "listings", params: params)
        end

        def search_listings(lat: nil, lng: nil, radius_km: nil, category: nil, min_price: nil, max_price: nil, limit: 20, offset: 0)
          params = compact_hash(
            lat: lat, lng: lng, radiusKm: radius_km, category: category,
            minPrice: min_price, maxPrice: max_price, limit: limit, offset: offset
          )
          request(:get, "listings/search", params: params)
        end

        def get_listing(id)
          request(:get, "listings/#{id}")
        end

        def create_listing(title:, description:, category:, condition:, price:, currency: nil, city: nil, latitude: nil, longitude: nil)
          body = compact_hash(
            title: title, description: description, category: category, condition: condition, price: price,
            currency: currency, city: city, latitude: latitude, longitude: longitude
          )
          request(:post, "listings", body: body)
        end

        def update_listing(id, title: nil, description: nil, price: nil)
          body = compact_hash(title: title, description: description, price: price)
          request(:patch, "listings/#{id}", body: body)
        end

        def add_listing_photo(listing_id, image_url)
          request(:post, "listings/#{listing_id}/photos", body: { image_url: image_url })
        end

        def archive_listing(id)
          request(:post, "listings/#{id}/archive", body: {})
        end
    end
  end
end
