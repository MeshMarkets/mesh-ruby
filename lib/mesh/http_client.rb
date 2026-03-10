# frozen_string_literal: true

require "faraday"
require "faraday/json"

module Mesh
  # Internal HTTP client that handles requests and authentication.
  class HttpClient
      def initialize(base_url)
        @base_url = base_url.to_s.sub(%r{/$}, "")
        @bearer_token = nil
      end

      attr_writer :bearer_token

      def request(method, path, params: nil, body: nil)
        path = "/#{path}" unless path.start_with?("/")
        headers = { "Accept" => "application/json" }
        headers["Authorization"] = "Bearer #{@bearer_token}" if @bearer_token

        response = conn.run_request(method, path, body, headers) do |req|
          req.params = params if params
        end

        unless response.success?
          msg = response.body.is_a?(Hash) && response.body["message"] ? response.body["message"] : response.body.to_s
          raise Error.new(msg, response.status)
        end

        response.body
      rescue Faraday::Error => e
        raise Error.new(e.message, nil)
      end

      private

      def conn
        @conn ||= Faraday.new(url: @base_url) do |f|
          f.request :json
          f.response :json
          f.adapter Faraday.default_adapter
        end
      end
    end
end
