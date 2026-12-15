# Stake/US/Quote.rb
# Stake::US::Quote

require_relative '../ResponseObject'

class Stake
  module US
    class Quote < ResponseObject
      class << self
        def find(client: nil, session_token: nil, symbol:)
          all(client: client, session_token: session_token, symbols: [symbol]).first
        end

        def all(client: nil, session_token: nil, symbols:)
          client_for(client, session_token).us_pricing_quotes_market_data(symbols: symbols).collect{|quote| from(quote)}
        end
      end

      field :ask, :decimal
      field :bid, :decimal
      field :close, :decimal
      field :close_ask, :decimal
      field :close_bid, :decimal
      field :consolidated_last_trade, :decimal
      field :consolidated_prior_close, :decimal
      field :daily_return_percentage_quote, :decimal
      field :daily_return_quote, :decimal
      field :high, :decimal
      field :last_trade, :decimal
      field :low, :decimal
      field :market_status
      field :open, :decimal
      field :overnight_ask, :decimal
      field :overnight_ask_timestamp, :time
      field :overnight_bid, :decimal
      field :overnight_bid_timestamp, :time
      field :overnight_last_trade, :decimal
      field :overnight_trade_timestamp, :time
      field :overnight_trading_status
      field :pre_post_market_daily_return_percentage, :decimal
      field :pre_post_market_daily_return_quote, :decimal
      field :pre_post_market_last_trade, :decimal
      field :prior_close, :decimal
      field :stake_instrument_id
      field :symbol
      field :trade_timestamp, :time
      field :trading_status
      field :volume, :integer
    end
  end
end
