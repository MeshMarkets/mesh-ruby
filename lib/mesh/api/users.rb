# frozen_string_literal: true

module Mesh
  module Api
    module Users
        def create_or_get_user(email: nil, phone: nil, profile_photo_url: nil, city: nil)
          body = compact_hash(email: email, phone: phone, profile_photo_url: profile_photo_url, city: city)
          request(:post, "users", body: body)
        end

        def get_user(id)
          request(:get, "users/#{id}")
        end

        def update_user(id, email: nil, phone: nil, profile_photo_url: nil, city: nil)
          body = compact_hash(email: email, phone: phone, profile_photo_url: profile_photo_url, city: city)
          request(:patch, "users/#{id}", body: body)
        end

        def get_trust_score(user_id)
          request(:get, "users/#{user_id}/trust-score")
        end

        def get_trust_events(user_id, limit: 50)
          request(:get, "users/#{user_id}/trust-events", params: { limit: limit })
        end
    end
  end
end
