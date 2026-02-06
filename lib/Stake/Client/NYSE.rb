# Stake/Client/NYSE.rb
# Stake::Client::NYSE

module Stake
  class Client
    module NYSE
      def quick_buy(exchange: 'NYSE')
        request_string = api(exchange).quick_buy_url
        do_request(request_string: request_string)
      end

      def quotes(exchange: 'NYSE', symbols:)
        request_string = api(exchange).quotes_url(symbols: symbols)
        do_request(request_string: request_string)
      end

      def rate(exchange: 'NYSE')
        request_string = api(exchange).rate_url
        do_request(request_string: request_string)
      end

      def ratings(exchange: 'NYSE', symbols:, limit:)
        request_string = api(exchange).ratings_url(symbols: symbols, limit: limit)
        do_request(request_string: request_string)
      end

      def sell_orders(exchange: 'NYSE')
        request_string = api(exchange).sell_orders_url
        do_request(request_string: request_string)
      end

      # BASE_NYSE_USER_ACCOUNTS_URL

      def account_transactions(exchange: 'NYSE')
        request_string = api(exchange).account_transactions_url
        do_request(request_string: request_string)
      end

      def cash_available(exchange: 'NYSE')
        request_string = api(exchange).cash_available_url
        do_request(request_string: request_string)
      end

      def equity_positions(exchange: 'NYSE')
        request_string = api(exchange).equity_positions_url
        do_request(request_string: request_string)
      end

      def transaction_details(exchange: 'NYSE', reference:, reference_type:)
        request_string = api(exchange).transaction_details_url(reference:, reference_type:)
        do_request(request_string: request_string)
      end

      def transaction_history(exchange: 'NYSE')
        request_string = api(exchange).transaction_history_url
        do_request(request_string: request_string)
      end
    end
  end
end
