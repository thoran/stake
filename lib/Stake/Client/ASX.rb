# Stake/Client/ASX.rb
# Stake::Client::ASX

module Stake
  class Client
    module ASX
      def instrument_from_symbol(exchange: 'ASX', symbol:)
        request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").instrument_from_symbol(symbol: symbol)
        do_request(request_string: request_string)
      end

      # BASE_ASX_ORDERS_URL

      def trade_activity(exchange: 'ASX')
        request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").trade_activity_url
        do_request(request_string: request_string)
      end

      # BASE_ASX_USER_ACCOUNTS_URL

      def transactions(exchange: 'ASX')
        request_string = Object.const_get("Stake::API::#{exchange.to_s.upcase}").transactions_url
        do_request(request_string: request_string)
      end
    end
  end
end
