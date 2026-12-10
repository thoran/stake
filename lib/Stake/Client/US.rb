# Stake/Client/US.rb
# Stake::Client::US

class Stake
  class Client
    module US
      # Fund

      def fund_details
        response = get(path: '/fund/details')
        handle_response(response)
      end

      def users_accounts_cash_available_for_withdrawal
        response = get(path: '/users/accounts/cashAvailableForWithdrawal')
        handle_response(response)
      end

      # Equity positions

      def users_accounts_v2_equity_positions
        response = get(path: '/users/accounts/v2/equityPositions')
        handle_response(response)
      end

      # Orders

      def users_accounts_v2_orders
        response = get(path: '/users/accounts/v2/orders')
        handle_response(response)
      end

      def orders_brokerage(order_amount:)
        response = get(path: '/orders/brokerage', args: {orderAmount: order_amount})
        handle_response(response)
      end

      # Products

      def products_get_product_suggestions(keyword:)
        response = get(path: "/products/getProductSuggestions/#{escaped(keyword)}")
        handle_response(response)
      end

      def products_search_product(symbol:, page: nil, max: nil)
        response = get(path: '/products/searchProduct', args: {symbol: symbol, page: page, max: max})
        handle_response(response)
      end

      # Quotes and ratings

      def us_pricing_quotes_market_data(symbols:)
        response = post(path: '/pricing/quotes/marketData', args: {symbols: Array(symbols)}, base_url: US_API_URL)
        handle_response(response)
      end

      # The tickers go as one value, separated by commas. Where there are none, the API answers {"message" => "No data returned"}.
      def data_calendar_ratings(tickers:, page_size: nil)
        response = get(path: '/data/calendar/ratings', args: {tickers: Array(tickers).join(','), pageSize: page_size})
        handle_response(response)
      end

      # Transactions

      def users_accounts_transactions
        response = get(path: '/users/accounts/transactions')
        handle_response(response)
      end

      def users_accounts_account_transactions(from: nil, to: nil, limit: nil, offset: nil, direction: nil)
        response = post(
          path: '/users/accounts/accountTransactions',
          args: {from: iso8601(from), to: iso8601(to), limit: limit, offset: offset, direction: direction}
        )
        handle_response(response)
      end

      # Money in and out.
      def users_accounts_transaction_history(from: nil, to: nil, limit: nil, offset: nil, direction: nil)
        response = post(
          path: '/users/accounts/transactionHistory',
          args: {from: iso8601(from), to: iso8601(to), limit: limit, offset: offset, direction: direction}
        )
        handle_response(response)
      end

      def users_accounts_transaction_details(reference:, reference_type:)
        response = get(path: '/users/accounts/transactionDetails', args: {reference: reference, referenceType: reference_type})
        handle_response(response)
      end

      # Wallet

      # A quote of the rate, converting nothing.
      def wallet_rate(from_currency:, to_currency:, from_amount:)
        response = post(path: '/wallet/rate', args: {fromCurrency: from_currency, toCurrency: to_currency, fromAmount: from_amount})
        handle_response(response)
      end

      # Utils

      def utils_market_status
        response = get(path: '/utils/marketStatus')
        handle_response(response)
      end
    end
  end
end
