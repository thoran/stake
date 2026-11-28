# Stake/API/NYSE.rb
# Stake::API::NYSE

module Stake
  class API
    class NYSE < API

      BASE_NYSE_URL = BASE_URL
      BASE_NYSE_ORDERS_URL = "#{BASE_NYSE_URL}/orders"
      BASE_NYSE_PRODUCTS_URL = "#{BASE_NYSE_URL}/products"
      BASE_NYSE_USER_ACCOUNTS_URL = "#{BASE_NYSE_URL}/users/accounts"
      BASE_NYSE_WATCHLIST_URL = 'https://api.prd.stakeover.io/us/instrument/watchlist'

      class << self
        def market_status_url
          "#{BASE_URL}/utils/marketStatus"
        end

        def quick_buy_url
          "#{BASE_URL}/purchaseorders/v2/quickBuy"
        end

        def quotes_url(symbols:)
          "#{BASE_URL}/quotes/marketData/#{symbols}"
        end

        def rate_url
          "#{BASE_URL}/wallet/rate"
        end

        def ratings_url(symbols:, limit:)
          "#{BASE_URL}/data/calendar/ratings?tickers=#{symbols}&pageSize=#{limit}"
        end

        def sell_orders_url
          "#{BASE_URL}/sellorders"
        end

        # BASE_NYSE_ORDERS_URL

        def brokerage_url(order_amount:)
          "#{BASE_NYSE_ORDERS_URL}/brokerage?orderAmount=#{order_amount}"
        end

        def cancel_order_url(order_id:)
          "#{BASE_NYSE_ORDERS_URL}/cancelOrder/#{order_id}"
        end

        # BASE_NYSE_PRODUCTS_URL

        def product_suggestions_url(keyword:)
          "#{BASE_NYSE_PRODUCTS_URL}/getProductSuggestions/#{keyword}"
        end

        def symbol_url(symbol:)
          "#{BASE_NYSE_PRODUCTS_URL}/searchProduct?symbol=#{symbol}&page=1&max=1"
        end

        # BASE_NYSE_USER_ACCOUNTS_URL

        def account_transactions_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/accountTransactions"
        end

        def cash_available_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/cashAvailableForWithdrawal"
        end

        def equity_positions_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/v2/equityPositions"
        end

        def orders_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/v2/orders"
        end

        def transaction_details_url(reference:, reference_type:)
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/transactionDetails?reference=#{reference}&referenceType=#{reference_type}"
        end

        def transaction_history_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/transactionHistory"
        end

        def transactions_url
          "#{BASE_NYSE_USER_ACCOUNTS_URL}/transactions"
        end

        # BASE_NYSE_WATCHLIST_URL

        def create_watchlist_url
          BASE_NYSE_WATCHLIST_URL
        end

        def get_watchlist_url(watchlist_id:)
          [BASE_NYSE_WATCHLIST_URL, watchlist_id].join('/')
        end

        def update_watchlist_url(watchlist_id:)
          [get_watchlist_url(watchlist_id: watchlist_id), 'items'].join('/')
        end

        def watchlists_url
          BASE_NYSE_WATCHLIST_URL + 's'
        end
      end # class << self

    end
  end
end
