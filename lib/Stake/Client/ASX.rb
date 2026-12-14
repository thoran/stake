# Stake/Client/ASX.rb
# Stake::Client::ASX

class Stake
  class Client
    module ASX
      # Cash

      def asx_cash
        response = get(path: '/asx/cash')
        handle_response(response)
      end

      # Instrument

      def asx_instrument_quote_two(symbol:)
        response = get(path: "/asx/instrument/quoteTwo/#{escaped(symbol)}")
        handle_response(response)
      end

      def asx_instrument_search(search_key:)
        response = get(path: '/asx/instrument/search', args: {searchKey: search_key})
        handle_response(response)
      end

      def asx_instrument_single_quote(symbol:)
        response = get(path: "/asx/instrument/singleQuote/#{escaped(symbol)}")
        handle_response(response)
      end

      # Sent with an empty JSON body. Answers with the instrument's instrumentId.
      def asx_instrument_view(symbol:)
        response = post(path: "/asx/instrument/view/#{escaped(symbol)}", args: {})
        handle_response(response)
      end

      # Orders

      def asx_orders
        response = get(path: '/asx/orders')
        handle_response(response)
      end

      def asx_orders_brokerage(order_amount:)
        response = get(path: '/asx/orders/brokerage', args: {orderAmount: order_amount})
        handle_response(response)
      end

      # The trades. With paginate: true, every page from page on is asked for, and their items returned together.
      def asx_orders_trade_activity(sort: nil, size: nil, page: nil, paginate: false)
        args = {sort: sort, size: size, page: page}
        if paginate
          get_paginated(path: '/asx/orders/tradeActivity', args: args)
        else
          handle_response(get(path: '/asx/orders/tradeActivity', args: args))
        end
      end

      # Transactions

      # Money in and out: deposits, withdrawals and dividends. Paged as asx_orders_trade_activity is.
      def asx_transactions(status: nil, action: nil, sort: nil, size: nil, page: nil, paginate: false)
        args = {status: status, action: action, sort: sort, size: size, page: page}
        if paginate
          get_paginated(path: '/asx/transactions', args: args)
        else
          handle_response(get(path: '/asx/transactions', args: args))
        end
      end
    end
  end
end
