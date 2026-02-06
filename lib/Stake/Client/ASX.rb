# Stake/Client/ASX.rb
# Stake::Client::ASX

module Stake
  class Client
    module ASX
      def instrument_from_symbol(exchange: 'ASX', symbol:)
        request_string = api(exchange).instrument_from_symbol(symbol: symbol)
        do_request(request_string: request_string)
      end

      # BASE_ASX_ORDERS_URL

      def trade_activity(exchange: 'ASX', paginate: false)
        request_string = api(exchange).trade_activity_url
        if paginate
          do_paginated_request(request_string: request_string)
        else
          do_request(request_string: request_string)
        end
      end
    end
  end
end
