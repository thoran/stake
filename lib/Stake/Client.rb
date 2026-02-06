# Stake/Client.rb
# Stake::Client

gem 'http.rb'
require 'http.rb'
require 'json'

require_relative 'Client/ASX'
require_relative 'Client/NYSE'

module Stake
  class Client

    include Client::ASX
    include Client::NYSE

    def initialize(api_token:)
      @api_token = api_token
    end

    def market_status(exchange:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").market_status_url
      do_request(request_string: request_string)
    end

    def create_session
      request_string = Stake::API.create_session_url
      do_request(request_string: request_string)
    end

    def fund_details
      request_string = Stake::API.fund_details_url
      do_request(request_string: request_string)
    end

    def get_account_balance
      request_string = Stake::API.get_account_balance_url
      do_request(request_string: request_string)
    end

    def user
      request_string = Stake::API.user_url
      do_request(request_string: request_string)
    end

    # orders

    def brokerage(exchange:, order_amount:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").brokerage_url(order_amount: order_amount)
      do_request(request_string: request_string)
    end

    def cancel_order(exchange:, order_id:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").cancel_order_url(order_id: order_id)
      do_request(request_string: request_string)
    end

    # ASX orders and NYSE user endpoints

    def orders(exchange:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").orders_url
      do_request(request_string: request_string)
    end

    # products

    def product_suggestions(exchange:, keyword:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").product_suggestions_url(keyword:)
      do_request(request_string: request_string)
    end

    def symbol(exchange:, symbol:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").symbol_url(symbol:)
      do_request(request_string: request_string)
    end

    # watchlist

    def create_watchlist(exchange:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").create_watchlist_url
      do_request(request_string: request_string)
    end

    def get_watchlist(exchange:, watchlist_id:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").get_watchlist_url(watchlist_id: watchlist_id)
      do_request(request_string: request_string)
    end

    def update_watchlist(exchange:, watchlist_id:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").update_watchlist_url(watchlist_id: watchlist_id)
      do_request(request_string: request_string)
    end

    def watchlists(exchange:)
      request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").watchlists_url
      do_request(request_string: request_string)
    end

    private

    def do_request(request_string:, args: {})
      headers = {
        'Accept' => 'application/json',
        'Content-Type' => 'application/json',
        'Stake-Session-Token' => @api_token,
      }
      response = HTTP.get(request_string, args, headers)
      JSON.parse(response.body)
    end

    def do_paginated_request(request_string:, items_key: 'items')
      all_items = []
      page = 0
      loop do
        args = {page: page}
        result = do_request(request_string: request_string, args: args)
        items = result[items_key]
        all_items.concat(items) if items
        break unless result['hasNext']
        page += 1
      end
      all_items
    end
  end
end
