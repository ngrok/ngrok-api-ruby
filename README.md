<!-- Code generated for API Clients. DO NOT EDIT. -->

# ngrok API client library for Ruby

This library wraps the [ngrok HTTP API](https://ngrok.com/docs/api) to make it
easier to consume in Ruby.

## Installation

This library is published on [Rubygems](https://rubygems.org/gems/ngrok-api)

```ruby
gem install ngrok-api
```

## Support

The best place to get support using this library is by opening a [new GitHub issue](https://github.com/ngrok/ngrok-api-ruby/issues/new/choose). For account or billing questions, contact [ngrok support](https://ngrok.com/support).

## Documentation

A quickstart guide and a full API reference are included in the [ngrok Ruby API documentation](https://ruby-api.docs.ngrok.com)

## Quickstart

Please consult the [documentation](https://ruby-api.docs.ngrok.com) for additional examples.

Create an [access token](https://ngrok.com/docs/iam/access-tokens) with `endpoints:read` and set `NGROK_API_KEY` to the token.
Set `NGROK_ENDPOINT_ID` to an endpoint ID from your account.

```ruby
require 'ngrokapi'

client = NgrokAPI::Client.new(api_key: ENV.fetch('NGROK_API_KEY'))
endpoint = client.endpoints.get(id: ENV.fetch('NGROK_ENDPOINT_ID'))
puts endpoint.id
```

## Local Documentation

Documentation can be generated with the command:

```ruby
bundle exec yard doc 'lib/**/*.rb'
```

This will generate documentation which can be viewed within the doc folder.

## Specs

Specs can be run with the command:

```ruby
bundle exec rake
```

This will generate a coverage report which can be viewed within the coverage folder.

## Rubocop

Rubocop can be run with the command:

```ruby
# Run rubocop on lib folder
bundle exec rubocop 'lib'

# Run rubcop on all files
bundle exec rubocop
```

## Building (internal)

This is intended for ngrok employees who are updating this client library.

On a standard Ubuntu machine, you will need these packages to get gems to build/install properly:

```bash
sudo apt install gcc make ruby-dev
```

Then to actually install:

```bash
gem install bundler --user-install

# may need to change the ruby version here if yours is different
~/.local/share/gem/ruby/3.0.0/bin/bundle install --path "$HOME/.local/share/gem"
```

This will update the Gemfile.lock as a side-effect.
