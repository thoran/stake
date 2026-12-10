# Stake/Client.rb
# Stake::Client

gem 'http.rb'
require 'http.rb'
require 'json'
require 'time'
require 'uri'

require_relative './Client/ASX'
require_relative './Client/US'
require_relative './Error'

class Stake
  class Client

    API_URL = 'https://api2.prd.hellostake.com/api'
    US_API_URL = 'https://api.prd.hellostake.com/us'

    include Client::ASX
    include Client::US

    # Account

    def user
      response = get(path: '/user')
      handle_response(response)
    end

    def cma_get_account_balance
      response = get(path: '/cma/getAccountBalance')
      handle_response(response)
    end

    attr_accessor :session_token

    private

    def initialize(session_token: nil)
      @session_token = session_token
      yield(self) if block_given?
    end

    def validate_args(args)
      missing_args = []
      args.each do |arg_name, value|
        missing_args << arg_name unless value
      end
      return if missing_args.empty?
      aggregate_error = missing_args.join(', ')
      copula = missing_args.count > 1 ? 'are' : 'is'
      raise ArgumentError, "#{aggregate_error} #{copula} missing."
    end

    def request_string(base_url, path)
      "#{base_url}#{path}"
    end

    # For a value put into a path: a space is %20 there, not +.
    def escaped(segment)
      URI.encode_uri_component(segment.to_s)
    end

    def iso8601(time)
      time.respond_to?(:iso8601) ? time.iso8601 : time
    end

    def headers
      {
        'Accept' => 'application/json',
        'Content-Type' => 'application/json',
        'Stake-Session-Token' => @session_token,
      }.compact
    end

    def do_request(verb:, path:, args: {}, base_url: API_URL)
      validate_args(session_token: @session_token)
      args = args.reject{|_, value| value.nil?}
      HTTP.send(verb.to_s.downcase, request_string(base_url, path), args, headers)
    end

    def get(path:, args: {}, base_url: API_URL)
      do_request(verb: 'GET', path: path, args: args, base_url: base_url)
    end

    def post(path:, args: {}, base_url: API_URL)
      do_request(verb: 'POST', path: path, args: args, base_url: base_url)
    end

    def error_class(code)
      case code.to_i
      when 400; Stake::InvalidRequestError
      when 401; Stake::AuthenticationError
      when 403; Stake::InsufficientPermissionError
      when 429; Stake::RateLimitError
      else Stake::APIError
      end
    end

    def parsed(response)
      return nil if response.body.to_s.empty?
      JSON.parse(response.body)
    rescue JSON::ParserError
      raise Stake::APIError.new(code: response.code, message: 'The response is not JSON.', body: response.body)
    end

    def handle_response(response)
      if response.success?
        parsed(response)
      else
        raise error_class(response.code).new(code: response.code, message: response.message, body: response.body)
      end
    end

    def get_paginated(path:, args: {}, items_key: 'items')
      all_items = []
      page = args[:page] || 0
      loop do
        result = handle_response(get(path: path, args: args.merge(page: page)))
        items = result[items_key]
        all_items.concat(items) if items
        break unless result['hasNext']
        page += 1
      end
      all_items
    end
  end
end
