# Stake/API/ASX.rb
# Stake::API::ASX

module Stake
  class API
    class ASX < API

      BASE_ASX_URL = "#{BASE_URL}/asx"
      BASE_ASX_ORDERS_URL = "#{BASE_ASX_URL}/orders"
      BASE_ASX_PRODUCTS_URL = "#{BASE_ASX_URL}/products"
      BASE_ASX_USER_ACCOUNTS_URL = "#{BASE_ASX_URL}/users/accounts"
      BASE_ASX_WATCHLIST_URL = "#{BASE_ASX_URL}/instrument/v2/watchlist"

      class << self
        def instrument_from_symbol(symbol:)
          "#{BASE_URL}/instrument/view/#{symbol}"
        end

        def market_status_url
          'https://early-bird-promo.hellostake.com/marketStatus'
        end

        # BASE_ASX_ORDERS_URL

        def brokerage_url(order_amount:)
          "#{BASE_ASX_ORDERS_URL}/brokerage?orderAmount=#{order_amount}"
        end

        def cancel_order_url(order_id:)
          "#{BASE_ASX_ORDERS_URL}/#{order_id}/cancel"
        end

        def orders_url
          BASE_ASX_ORDERS_URL
        end

        def trade_activity_url
          "#{BASE_ASX_ORDERS_URL}/orders/tradeActivity"
        end

        # BASE_ASX_PRODUCTS_URL

        def product_suggestions_url(keyword:)
          "#{BASE_ASX_PRODUCTS_URL}/instrument/search?searchKey=#{keyword}"
        end

        def symbol_url(symbol:)
          "#{BASE_ASX_PRODUCTS_URL}/instrument/singleQuote/#{symbol}"
        end

        # BASE_ASX_USER_ACCOUNTS_URL

        def transactions_url
          "#{BASE_ASX_USER_ACCOUNTS_URL}/transactions"
        end

        # BASE_ASX_WATCHLIST_URL

        def create_watchlist_url
          BASE_ASX_WATCHLIST_URL
        end

        def get_watchlist_url(watchlist_id:)
          [BASE_ASX_WATCHLIST_URL, watchlist_id].join('/')
        end

        def update_watchlist_url(watchlist_id:)
          [read_watchlist(watchlist_id: watchlist_id), 'items'].join('/')
        end

        def watchlists_url
          BASE_ASX_WATCHLIST_URL + 's'
        end
      end # class << self

    end
  end
end
