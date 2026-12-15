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

      attribute :ask, :decimal
      attribute :bid, :decimal
      attribute :close, :decimal
      attribute :close_ask, :decimal
      attribute :close_bid, :decimal
      attribute :consolidated_last_trade, :decimal
      attribute :consolidated_prior_close, :decimal
      attribute :daily_return_percentage_quote, :decimal
      attribute :daily_return_quote, :decimal
      attribute :high, :decimal
      attribute :last_trade, :decimal
      attribute :low, :decimal
      attribute :market_status
      attribute :open, :decimal
      attribute :overnight_ask, :decimal
      attribute :overnight_ask_timestamp, :time
      attribute :overnight_bid, :decimal
      attribute :overnight_bid_timestamp, :time
      attribute :overnight_last_trade, :decimal
      attribute :overnight_trade_timestamp, :time
      attribute :overnight_trading_status
      attribute :pre_post_market_daily_return_percentage, :decimal
      attribute :pre_post_market_daily_return_quote, :decimal
      attribute :pre_post_market_last_trade, :decimal
      attribute :prior_close, :decimal
      attribute :stake_instrument_id
      attribute :symbol
      attribute :trade_timestamp, :time
      attribute :trading_status
      attribute :volume, :integer
    end
  end
end
