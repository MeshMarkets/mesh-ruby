# Mesh Ruby SDK

Ruby client for the Mesh API. Uses Faraday for HTTP.

## Installation

Add to your Gemfile:

```ruby
gem "mesh-ruby"
```

Or install directly:

```bash
gem install mesh-ruby
```

For local development, use a path:

```ruby
# Gemfile
gem "mesh-ruby", path: "../sdk/ruby"
```

## Usage

```ruby
require "mesh"

client = Mesh::Client.new("https://api.example.com")

# Set JWT token when user authenticates (Supabase session.access_token)
client.set_bearer_token(session.access_token)

# Public endpoints
health = client.get_health
user = client.get_user("user-id")
listings = client.list_listings(limit: 20)
search = client.search_listings(lat: 37.7, lng: -122.4, radius_km: 10)

# Authenticated endpoints
me = client.create_or_get_user(email: "user@example.com")
offer = client.submit_offer("listing-id", 99.99, message: "Hi")
transactions = client.list_transactions_as_buyer
```

## Error handling

```ruby
begin
  client.get_user("invalid-id")
rescue Mesh::Error => e
  puts "Error: #{e.message} (status: #{e.status_code})"
end
```
