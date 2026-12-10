# test/Stake/Client_test.rb

# Notes:
# 1. WebMock allows no connection out, so as nothing is sent to Stake. Each request is stubbed, with made-up bodies.
# 2. The request methods are private, each endpoint method being public, so they're called with send.

require_relative '../helper'

describe Stake::Client do
  def client
    Stake::Client.new(session_token: 'token-1')
  end

  def url(path)
    "https://api2.prd.hellostake.com/api#{path}"
  end

  def response_to(client, path)
    client.send(:handle_response, client.send(:get, path: path))
  end

  describe ".new" do
    it "takes the session token as a keyword" do
      client = Stake::Client.new(session_token: 'token-1')
      _(client.session_token).must_equal('token-1')
    end

    it "yields the client" do
      client = Stake::Client.new{|c| c.session_token = 'token-1'}
      _(client.session_token).must_equal('token-1')
    end
  end

  describe "a request" do
    it "sends the session token and asks for JSON" do
      stub_request(:get, url('/user')).to_return(body: '{}')
      client.send(:get, path: '/user')
      assert_requested(:get, url('/user'), headers: {'Accept' => 'application/json', 'Content-Type' => 'application/json', 'Stake-Session-Token' => 'token-1'})
    end

    it "names the session token as missing, where none was given" do
      error = _{Stake::Client.new.send(:get, path: '/user')}.must_raise(ArgumentError)
      _(error.message).must_equal('session_token is missing.')
    end

    it "sends a GET's args in the query string, leaving out those which are nil" do
      stub_request(:get, url('/orders')).with(query: {'page' => '1'}).to_return(body: '{}')
      client.send(:get, path: '/orders', args: {page: 1, limit: nil})
      assert_requested(:get, url('/orders'), query: {'page' => '1'})
    end

    it "repeats the key of an array among a GET's args" do
      original_notation = WebMock::Config.instance.query_values_notation
      WebMock::Config.instance.query_values_notation = :flat_array
      stub_request(:get, /orders/).to_return(body: '{}')
      client.send(:get, path: '/orders', args: {status: ['A', 'B']})
      assert_requested(:get, /orders/){|request| request.uri.query == 'status=A&status=B'}
    ensure
      WebMock::Config.instance.query_values_notation = original_notation
    end

    it "sends a POST's args as a JSON body" do
      stub_request(:post, url('/quotes')).to_return(body: '{}')
      client.send(:post, path: '/quotes', args: {symbols: ['ABC']})
      assert_requested(:post, url('/quotes'), body: JSON.dump({'symbols' => ['ABC']}))
    end
  end

  describe "the exchanges' endpoints" do
    it "are the client's own, from Client::ASX and Client::US" do
      _(Stake::Client.include?(Stake::Client::ASX)).must_equal(true)
      _(Stake::Client.include?(Stake::Client::US)).must_equal(true)
    end

    # A module included later, or the client itself, would otherwise hide a method of the same name, silently.
    it "share no names with each other or with the client's own" do
      asx = Stake::Client::ASX.public_instance_methods(false)
      us = Stake::Client::US.public_instance_methods(false)
      own = Stake::Client.public_instance_methods(false)
      _(asx & us).must_be_empty
      _((asx + us) & own).must_be_empty
    end

    it "are named after their whole paths, the ASX's beginning with asx_" do
      _(Stake::Client::ASX.public_instance_methods(false).reject{|name| name.start_with?('asx_')}).must_be_empty
      _(Stake::Client::US.public_instance_methods(false).select{|name| name.start_with?('asx_')}).must_be_empty
    end
  end

  describe "#user" do
    it "GETs /api/user, returning the body parsed" do
      stub_request(:get, url('/user')).to_return(body: JSON.dump({'userId' => 'user-1'}))
      _(client.user).must_equal({'userId' => 'user-1'})
      assert_requested(:get, url('/user'), headers: {'Stake-Session-Token' => 'token-1'})
    end
  end

  describe "#cma_get_account_balance" do
    it "GETs /api/cma/getAccountBalance" do
      stub_request(:get, url('/cma/getAccountBalance')).to_return(body: JSON.dump({'balance' => 100.5}))
      _(client.cma_get_account_balance).must_equal({'balance' => 100.5})
      assert_requested(:get, url('/cma/getAccountBalance'))
    end
  end

  describe "Client::ASX" do
    describe "#asx_instrument_quote_two" do
      it "GETs /api/asx/instrument/quoteTwo/{symbol}" do
        stub_request(:get, url('/asx/instrument/quoteTwo/ASX')).to_return(body: JSON.dump([{'marketStatus' => 'CLOSED'}]))
        _(client.asx_instrument_quote_two(symbol: 'ASX')).must_equal([{'marketStatus' => 'CLOSED'}])
        assert_requested(:get, url('/asx/instrument/quoteTwo/ASX'))
      end

      it "escapes the symbol" do
        stub_request(:get, url('/asx/instrument/quoteTwo/A%2FB')).to_return(body: '[]')
        client.asx_instrument_quote_two(symbol: 'A/B')
        assert_requested(:get, url('/asx/instrument/quoteTwo/A%2FB'))
      end
    end

    describe "#asx_instrument_search" do
      it "GETs /api/asx/instrument/search with the search key as searchKey" do
        stub_request(:get, url('/asx/instrument/search')).with(query: {'searchKey' => 'bank group'}).to_return(body: JSON.dump([{'symbol' => 'ABC'}]))
        _(client.asx_instrument_search(search_key: 'bank group')).must_equal([{'symbol' => 'ABC'}])
        assert_requested(:get, url('/asx/instrument/search'), query: {'searchKey' => 'bank group'})
      end
    end

    describe "#asx_instrument_single_quote" do
      it "GETs /api/asx/instrument/singleQuote/{symbol}, the symbol escaped" do
        stub_request(:get, url('/asx/instrument/singleQuote/A%2FB')).to_return(body: JSON.dump({'symbol' => 'A/B'}))
        _(client.asx_instrument_single_quote(symbol: 'A/B')).must_equal({'symbol' => 'A/B'})
        assert_requested(:get, url('/asx/instrument/singleQuote/A%2FB'))
      end
    end

    describe "#asx_orders" do
      it "GETs /api/asx/orders" do
        stub_request(:get, url('/asx/orders')).to_return(body: JSON.dump([{'orderId' => 'order-1'}]))
        _(client.asx_orders).must_equal([{'orderId' => 'order-1'}])
        assert_requested(:get, url('/asx/orders'))
      end
    end

    describe "#asx_orders_brokerage" do
      it "GETs /api/asx/orders/brokerage with the order amount as orderAmount" do
        stub_request(:get, url('/asx/orders/brokerage')).with(query: {'orderAmount' => '1000.5'}).to_return(body: JSON.dump({'brokerageFee' => 3}))
        _(client.asx_orders_brokerage(order_amount: 1000.5)).must_equal({'brokerageFee' => 3})
        assert_requested(:get, url('/asx/orders/brokerage'), query: {'orderAmount' => '1000.5'})
      end
    end

    describe "#asx_orders_trade_activity" do
      it "GETs /api/asx/orders/tradeActivity, sending only the args given" do
        stub_request(:get, url('/asx/orders/tradeActivity')).with(query: {'size' => '3', 'page' => '0'}).to_return(body: JSON.dump({'items' => [], 'hasNext' => false}))
        _(client.asx_orders_trade_activity(size: 3, page: 0)).must_equal({'items' => [], 'hasNext' => false})
        assert_requested(:get, url('/asx/orders/tradeActivity'), query: {'size' => '3', 'page' => '0'})
      end

      it "returns every page's items together, where paginated" do
        stub_request(:get, url('/asx/orders/tradeActivity')).with(query: {'size' => '2', 'page' => '0'}).to_return(body: JSON.dump({'items' => [1, 2], 'hasNext' => true}))
        stub_request(:get, url('/asx/orders/tradeActivity')).with(query: {'size' => '2', 'page' => '1'}).to_return(body: JSON.dump({'items' => [3], 'hasNext' => false}))
        _(client.asx_orders_trade_activity(size: 2, paginate: true)).must_equal([1, 2, 3])
      end
    end

    describe "#asx_transactions" do
      it "GETs /api/asx/transactions, a list being sent as a repeated key" do
        stub_request(:get, /#{Regexp.escape(url('/asx/transactions'))}/).to_return(body: JSON.dump({'items' => [], 'hasNext' => false}))
        client.asx_transactions(status: ['PENDING', 'AWAITING_APPROVAL'], sort: ['insertedAt,asc'], size: 100)
        assert_requested(:get, url('/asx/transactions') + '?status=PENDING&status=AWAITING_APPROVAL&sort=insertedAt%2Casc&size=100')
      end

      it "returns every page's items together, where paginated, keeping the other args" do
        stub_request(:get, url('/asx/transactions')).with(query: {'action' => 'DEPOSIT', 'page' => '0'}).to_return(body: JSON.dump({'items' => [1], 'hasNext' => true}))
        stub_request(:get, url('/asx/transactions')).with(query: {'action' => 'DEPOSIT', 'page' => '1'}).to_return(body: JSON.dump({'items' => [2], 'hasNext' => false}))
        _(client.asx_transactions(action: 'DEPOSIT', paginate: true)).must_equal([1, 2])
      end
    end

    describe "#asx_instrument_view" do
      it "POSTs an empty JSON body to /api/asx/instrument/view/{symbol}, the symbol escaped" do
        stub_request(:post, url('/asx/instrument/view/A%2FB')).to_return(status: 201, body: JSON.dump({'instrumentId' => 'instrument-1'}))
        _(client.asx_instrument_view(symbol: 'A/B')).must_equal({'instrumentId' => 'instrument-1'})
        assert_requested(:post, url('/asx/instrument/view/A%2FB'), body: '{}')
      end
    end
  end

  describe "Client::US" do
    describe "#users_accounts_v2_orders" do
      it "GETs /api/users/accounts/v2/orders" do
        stub_request(:get, url('/users/accounts/v2/orders')).to_return(body: JSON.dump([{'orderID' => 'order-1'}]))
        _(client.users_accounts_v2_orders).must_equal([{'orderID' => 'order-1'}])
        assert_requested(:get, url('/users/accounts/v2/orders'))
      end
    end

    describe "#orders_brokerage" do
      it "GETs /api/orders/brokerage with the order amount as orderAmount" do
        stub_request(:get, url('/orders/brokerage')).with(query: {'orderAmount' => '250'}).to_return(body: JSON.dump({'fixedFee' => 3}))
        _(client.orders_brokerage(order_amount: 250)).must_equal({'fixedFee' => 3})
        assert_requested(:get, url('/orders/brokerage'), query: {'orderAmount' => '250'})
      end
    end

    describe "#products_get_product_suggestions" do
      it "GETs /api/products/getProductSuggestions/{keyword}, the keyword escaped" do
        stub_request(:get, url('/products/getProductSuggestions/electric%20cars')).to_return(body: JSON.dump({'instruments' => []}))
        _(client.products_get_product_suggestions(keyword: 'electric cars')).must_equal({'instruments' => []})
        assert_requested(:get, url('/products/getProductSuggestions/electric%20cars'))
      end
    end

    describe "#products_search_product" do
      it "GETs /api/products/searchProduct with the symbol, leaving out page and max unless given" do
        stub_request(:get, url('/products/searchProduct')).with(query: {'symbol' => 'ABC'}).to_return(body: JSON.dump({'products' => []}))
        _(client.products_search_product(symbol: 'ABC')).must_equal({'products' => []})
        assert_requested(:get, url('/products/searchProduct'), query: {'symbol' => 'ABC'})
      end

      it "sends page and max where given" do
        stub_request(:get, url('/products/searchProduct')).with(query: {'symbol' => 'ABC', 'page' => '1', 'max' => '1'}).to_return(body: '{}')
        client.products_search_product(symbol: 'ABC', page: 1, max: 1)
        assert_requested(:get, url('/products/searchProduct'), query: {'symbol' => 'ABC', 'page' => '1', 'max' => '1'})
      end
    end

    describe "#users_accounts_transactions" do
      it "GETs /api/users/accounts/transactions" do
        stub_request(:get, url('/users/accounts/transactions')).to_return(body: JSON.dump({'transactions' => []}))
        _(client.users_accounts_transactions).must_equal({'transactions' => []})
        assert_requested(:get, url('/users/accounts/transactions'))
      end
    end

    describe "#users_accounts_account_transactions" do
      def account_transactions_url
        url('/users/accounts/accountTransactions')
      end

      it "POSTs only the args given, a Time and a Date in ISO 8601 form" do
        stub_request(:post, account_transactions_url).to_return(body: '[]')
        client.users_accounts_account_transactions(from: Date.new(2026, 1, 2), to: Time.utc(2026, 3, 4, 5, 6, 7), limit: 10, direction: 'prev')
        assert_requested(:post, account_transactions_url, body: JSON.dump({'from' => '2026-01-02', 'to' => '2026-03-04T05:06:07Z', 'limit' => 10, 'direction' => 'prev'}))
      end

      it "sends a String as it is, and an empty body where nothing is given" do
        stub_request(:post, account_transactions_url).to_return(body: '[]')
        client.users_accounts_account_transactions(from: '2026-01-02T00:00:00.000Z')
        client.users_accounts_account_transactions
        assert_requested(:post, account_transactions_url, body: JSON.dump({'from' => '2026-01-02T00:00:00.000Z'}))
        assert_requested(:post, account_transactions_url, body: '{}')
      end
    end

    describe "#users_accounts_transaction_history" do
      it "POSTs to /api/users/accounts/transactionHistory as account transactions are" do
        stub_request(:post, url('/users/accounts/transactionHistory')).to_return(body: '[]')
        client.users_accounts_transaction_history(to: Date.new(2026, 3, 4), offset: 20)
        assert_requested(:post, url('/users/accounts/transactionHistory'), body: JSON.dump({'to' => '2026-03-04', 'offset' => 20}))
      end
    end

    describe "#users_accounts_transaction_details" do
      it "GETs /api/users/accounts/transactionDetails with the reference type as referenceType" do
        stub_request(:get, url('/users/accounts/transactionDetails')).with(query: {'reference' => 'ref-1', 'referenceType' => 'DIVIDEND'}).to_return(body: JSON.dump({'reference' => 'ref-1'}))
        _(client.users_accounts_transaction_details(reference: 'ref-1', reference_type: 'DIVIDEND')).must_equal({'reference' => 'ref-1'})
        assert_requested(:get, url('/users/accounts/transactionDetails'), query: {'reference' => 'ref-1', 'referenceType' => 'DIVIDEND'})
      end
    end

    describe "#utils_market_status" do
      it "GETs /api/utils/marketStatus, a 202 being a success" do
        stub_request(:get, url('/utils/marketStatus')).to_return(status: 202, body: JSON.dump({'response' => {'status' => {'current' => 'close'}}}))
        _(client.utils_market_status).must_equal({'response' => {'status' => {'current' => 'close'}}})
        assert_requested(:get, url('/utils/marketStatus'))
      end
    end

    describe "#fund_details" do
      it "GETs /api/fund/details" do
        stub_request(:get, url('/fund/details')).to_return(body: JSON.dump({'fundsInFlight' => []}))
        _(client.fund_details).must_equal({'fundsInFlight' => []})
        assert_requested(:get, url('/fund/details'))
      end
    end

    describe "#users_accounts_cash_available_for_withdrawal" do
      it "GETs /api/users/accounts/cashAvailableForWithdrawal" do
        stub_request(:get, url('/users/accounts/cashAvailableForWithdrawal')).to_return(body: JSON.dump({'cashAvailableForWithdrawal' => 10.5}))
        _(client.users_accounts_cash_available_for_withdrawal).must_equal({'cashAvailableForWithdrawal' => 10.5})
        assert_requested(:get, url('/users/accounts/cashAvailableForWithdrawal'))
      end
    end

    describe "#users_accounts_v2_equity_positions" do
      it "GETs /api/users/accounts/v2/equityPositions" do
        stub_request(:get, url('/users/accounts/v2/equityPositions')).to_return(body: JSON.dump({'equityPositions' => []}))
        _(client.users_accounts_v2_equity_positions).must_equal({'equityPositions' => []})
        assert_requested(:get, url('/users/accounts/v2/equityPositions'))
      end
    end

    describe "#us_pricing_quotes_market_data" do
      def quotes_url
        'https://api.prd.hellostake.com/us/pricing/quotes/marketData'
      end

      it "POSTs the symbols to the second host" do
        stub_request(:post, quotes_url).to_return(body: JSON.dump([{'symbol' => 'ABC'}]))
        _(client.us_pricing_quotes_market_data(symbols: ['ABC', 'DEF'])).must_equal([{'symbol' => 'ABC'}])
        assert_requested(:post, quotes_url, body: JSON.dump({'symbols' => ['ABC', 'DEF']}))
      end

      it "sends one symbol given alone as a list" do
        stub_request(:post, quotes_url).to_return(body: '[]')
        client.us_pricing_quotes_market_data(symbols: 'ABC')
        assert_requested(:post, quotes_url, body: JSON.dump({'symbols' => ['ABC']}))
      end
    end

    describe "#data_calendar_ratings" do
      it "GETs /api/data/calendar/ratings, the tickers as one value separated by commas" do
        stub_request(:get, url('/data/calendar/ratings') + '?tickers=ABC%2CDEF&pageSize=4').to_return(body: JSON.dump({'ratings' => []}))
        _(client.data_calendar_ratings(tickers: ['ABC', 'DEF'], page_size: 4)).must_equal({'ratings' => []})
        assert_requested(:get, url('/data/calendar/ratings') + '?tickers=ABC%2CDEF&pageSize=4')
      end

      it "sends a String of tickers as it is, and no pageSize unless given" do
        stub_request(:get, url('/data/calendar/ratings') + '?tickers=ABC%2CDEF').to_return(body: JSON.dump({'message' => 'No data returned'}))
        _(client.data_calendar_ratings(tickers: 'ABC,DEF')).must_equal({'message' => 'No data returned'})
        assert_requested(:get, url('/data/calendar/ratings') + '?tickers=ABC%2CDEF')
      end
    end

    describe "#wallet_rate" do
      it "POSTs the currencies and amount to /api/wallet/rate in camelCase" do
        stub_request(:post, url('/wallet/rate')).to_return(body: JSON.dump({'rate' => 0.65}))
        _(client.wallet_rate(from_currency: 'AUD', to_currency: 'USD', from_amount: 100)).must_equal({'rate' => 0.65})
        assert_requested(:post, url('/wallet/rate'), body: JSON.dump({'fromCurrency' => 'AUD', 'toCurrency' => 'USD', 'fromAmount' => 100}))
      end
    end
  end

  describe "#escaped" do
    it "escapes a value for a path, a space as %20" do
      _(client.send(:escaped, 'a b+c/d')).must_equal('a%20b%2Bc%2Fd')
    end

    it "takes a value which isn't a String" do
      _(client.send(:escaped, 123)).must_equal('123')
    end
  end

  describe "#handle_response" do
    it "returns the body parsed" do
      stub_request(:get, url('/user')).to_return(body: JSON.dump({'balance' => 100.5}))
      _(response_to(client, '/user')).must_equal({'balance' => 100.5})
    end

    it "returns nil for a success with no body" do
      stub_request(:get, url('/user')).to_return(status: 204, body: '')
      _(response_to(client, '/user')).must_be_nil
    end

    it "raises Stake::APIError for a success whose body isn't JSON" do
      stub_request(:get, url('/user')).to_return(body: '<html></html>')
      error = _{response_to(client, '/user')}.must_raise(Stake::APIError)
      _(error.message).must_equal('The response is not JSON.')
      _(error.body).must_equal('<html></html>')
    end

    {
      400 => Stake::InvalidRequestError,
      401 => Stake::AuthenticationError,
      403 => Stake::InsufficientPermissionError,
      429 => Stake::RateLimitError,
      500 => Stake::APIError,
    }.each do |status, error_class|
      it "raises #{error_class} for a #{status}, with the code, message and body" do
        stub_request(:get, url('/user')).to_return(status: [status, 'Message'], body: 'Body')
        error = _{response_to(client, '/user')}.must_raise(error_class)
        _(error).must_be_kind_of(Stake::Error)
        _(error.code).must_equal(status.to_s)
        _(error.message).must_equal('Message')
        _(error.body).must_equal('Body')
        _(error.to_s).must_equal("#{error_class} (#{status}): Message")
      end
    end
  end

  describe "#get_paginated" do
    it "asks for each page until there's no next, and returns the items together" do
      stub_request(:get, url('/transactions')).with(query: {'page' => '0'}).to_return(body: JSON.dump({'items' => [1, 2], 'hasNext' => true}))
      stub_request(:get, url('/transactions')).with(query: {'page' => '1'}).to_return(body: JSON.dump({'items' => [3], 'hasNext' => false}))
      _(client.send(:get_paginated, path: '/transactions')).must_equal([1, 2, 3])
    end

    it "sends the other args with each page, starting from the page given" do
      stub_request(:get, url('/transactions')).with(query: {'size' => '1', 'page' => '2'}).to_return(body: JSON.dump({'items' => [3], 'hasNext' => false}))
      _(client.send(:get_paginated, path: '/transactions', args: {size: 1, page: 2})).must_equal([3])
    end
  end
end
