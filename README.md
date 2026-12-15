# stake

## Description

A Ruby API client for Stake (hellostake.com) share-trading platform.


## Installation

Add this line to your application's Gemfile:

```ruby
  gem 'stake'
```

And then execute:

```bash
  $ bundle
```

Or install it yourself as:

```bash
  $ gem install stake
```

## Usage

### Setup

There's three ways to do setup...

1. Supply a session token upon instantiation:

```ruby
  require 'stake'

  client = Stake::Client.new(session_token: session_token)
```

2. Or via the setter:

```ruby
  client = Stake::Client.new
  client.session_token = session_token
```

3. Or with a block:

```ruby
  client = Stake::Client.new do |c|
    c.session_token = session_token
  end
```

A request made without one raises `ArgumentError`, `session_token is missing.`


### Method names

Each method is named for its endpoint's path below `/api`, or below `/us` on Stake's second host, in snake case:

```ruby
client.asx_orders_brokerage # /api/asx/orders/brokerage
client.us_pricing_quotes_market_data # /us/pricing/quotes/marketData
```

Arguments take the API's own parameter names, in snake case.


### Account Info

```ruby
  client.user
```


### The ASX API

```ruby
  client.asx_cash
  client.asx_instrument_search(search_key: 'BHP')
  client.asx_instrument_single_quote(symbol: 'BHP')
  client.asx_instrument_quote_two(symbol: 'BHP')
  client.asx_instrument_view(symbol: 'BHP')
  client.asx_orders
  client.asx_orders_brokerage(order_amount: 1000)
  client.asx_orders_trade_activity(size: 20, page: 0)
  client.asx_transactions(status: ['PENDING', 'AWAITING_APPROVAL'], sort: 'insertedAt,desc', size: 20)
```


### The US API

```ruby
  client.users_accounts_cash
  client.users_accounts_cash_available_for_withdrawal
  client.users_accounts_v2_equity_positions
  client.users_accounts_v2_orders
  client.orders_brokerage(order_amount: 1000)
  client.products_get_product_suggestions(keyword: 'apple')
  client.products_search_product(symbol: 'AAPL')
  client.us_pricing_quotes_market_data(symbols: ['AAPL', 'MSFT'])
  client.data_calendar_ratings(tickers: ['AAPL', 'MSFT'], page_size: 10)
  client.users_accounts_transactions
  client.users_accounts_account_transactions(from: Time.now - 86400 * 30, to: Time.now)
  client.users_accounts_transaction_history(from: Time.now - 86400 * 30, to: Time.now, limit: 20)
  client.users_accounts_transaction_details(reference: reference, reference_type: reference_type)
  client.utils_market_status
```

`Time` or `Date` objects supplied via `from:` or `to:` are sent in ISO 8601 form.


### Pagination

`asx_orders_trade_activity` and `asx_transactions` return one page, as Stake gives it. Given `paginate: true`, they ask for each page in turn, from `page:` or the first, until Stake says there's no next, and return the items of all of them as one Array:

```ruby
  client.asx_orders_trade_activity(paginate: true)
  client.asx_transactions(size: 50, paginate: true)
```


### Responses and errors

Each method returns the response's JSON, parsed, or `nil` where the response has no body.

A response which isn't a success raises a `Stake::Error`, carrying its `code`, `message` and `body`:

- 400: `Stake::InvalidRequestError`
- 401: `Stake::AuthenticationError`
- 403: `Stake::InsufficientPermissionError`
- 429: `Stake::RateLimitError`
- anything else: `Stake::APIError`, which is also raised when a success's body isn't JSON.


### Value objects

`Stake::ASX` and `Stake::US` hold an object for each response, whose attributes are named for the response's keys, in snake case. Each loads itself, given a client or a session token:

```ruby
  Stake::ASX::Quote.find(session_token: session_token, symbol: 'BHP')
  Stake::ASX::Quote.all(client: client, symbols: ['BHP', 'CBA'])
  Stake::ASX::Cash.find(client: client)
  Stake::ASX::Order.all(client: client)
  Stake::ASX::Trade.all(client: client, sort: 'completedTimestamp,desc')
  Stake::ASX::Transaction.all(client: client, action: 'DEPOSIT')
  Stake::US::Quote.find(client: client, symbol: 'AAPL')
  Stake::US::MarketStatus.find(client: client).response.status.current
  Stake::US::Cash.find(client: client)
  Stake::US::EquityPositions.find(client: client).equity_positions
  Stake::US::Transaction.all(client: client, from: Time.now - 86400 * 30, to: Time.now, limit: 100)
```

Each has every key its response is known to send, as `Stake::ASX::Quote#points_change`, `Stake::US::Quote#overnight_bid`, and `Stake::US::EquityPositions#equity_value`. Prices and amounts are `BigDecimal`, counts `Integer`, and times `Time`, whichever form Stake sends them in. A Hash within a response is an object of its own, as an ASX transaction's `metadata` and a US market status's `response` are, and each in an Array of them, as the `Stake::US::Position`s in `equity_positions` are. Anything else is as sent, such as a side of `'BUY'` or a status of `'ACTIVE'`.

Each keeps its response as `raw`, with every key, known here or not.

`Stake::ASX::Trade.all` and `Stake::ASX::Transaction.all` ask for every page, taking the call's other arguments. `Stake::US::Transaction.all` needs `from:` and `to:`, and takes `limit:`, `offset:`, and `direction:`.

`.from` makes one from a response already to hand:

```ruby
  Stake::ASX::Quote.from(client.asx_instrument_single_quote(symbol: 'BHP'))
```


## Contributing

1. Fork it: https://github.com/thoran/stake/fork
2. Create your feature branch: `git checkout -b my-new-feature`
3. Commit your changes: `git commit -am 'Add some feature'`
4. Push to the branch: `git push origin my-new-feature`
5. Create a new pull request
