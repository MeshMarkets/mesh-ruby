# frozen_string_literal: true

module Mesh
  module Api
      module Notifications
        def list_notifications(limit: 50, offset: 0)
          request(:get, "notifications", params: { limit: limit, offset: offset })
        end

        def mark_notification_read(id)
          request(:patch, "notifications/#{id}/read", body: {})
        end
      end
    end
end
