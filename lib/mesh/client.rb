# frozen_string_literal: true

require "mesh/error"
require "mesh/http_client"
require "mesh/api/health"
require "mesh/api/users"
require "mesh/api/listings"
require "mesh/api/offers"
require "mesh/api/transactions"
require "mesh/api/escrow"
require "mesh/api/exchanges"
require "mesh/api/media"
require "mesh/api/reviews"
require "mesh/api/notifications"

module Mesh
  # Main client for the Mesh API.
  # Composes HTTP client and API modules for a clean separation of concerns.
  class Client
    include Api::Health
    include Api::Users
    include Api::Listings
    include Api::Offers
    include Api::Transactions
    include Api::Escrow
    include Api::Exchanges
    include Api::Media
    include Api::Reviews
    include Api::Notifications

    def initialize(base_url)
      @http = HttpClient.new(base_url)
    end

    def set_bearer_token(token)
      @http.bearer_token = token
    end

    private

    def request(method, path, params: nil, body: nil)
      @http.request(method, path, params: params, body: body)
    end

    def compact_hash(**kwargs)
      kwargs.compact
    end
  end
end
