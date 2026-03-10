# Standalone Repository Setup

This document describes how to publish and use mesh-ruby as its own repository.

## Prerequisites

- Ruby 3.0+

## Development

```bash
bundle install
bundle exec ruby -r ./lib/mesh.rb -e "puts 'OK'"
```

## Publishing

```bash
gem build mesh-ruby.gemspec
gem push mesh-ruby-1.0.0.gem
```

## Usage (Consumers)

```ruby
gem 'mesh-ruby'
```

```ruby
require 'mesh'

client = Mesh::Client.new(base_url: 'https://api.example.com')
client.set_bearer_token(session[:access_token])
health = client.get_health
```

## Dependencies on Other Repos

- **mesh-core**: All API calls; consumers pass `base_url`
