# frozen_string_literal: true

module Mesh
  module Api
      module Media
        def get_presigned_upload_url(listing_id, content_type)
          request(:post, "media/presigned-upload", body: { listing_id: listing_id, content_type: content_type })
        end
      end
    end
end
