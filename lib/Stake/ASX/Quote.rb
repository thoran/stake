# Stake/ASX/Quote.rb
# Stake::ASX::Quote

require_relative '../ResponseObject'

class Stake
  module ASX
    class Quote < ResponseObject
      class << self
        def find(client: nil, session_token: nil, symbol:)
          from(client_for(client, session_token).asx_instrument_single_quote(symbol: symbol))
        end

        # The ASX is asked once for each symbol, having no call for several at once.
        def all(client: nil, session_token: nil, symbols:)
          client = client_for(client, session_token)
          Array(symbols).collect{|symbol| find(client: client, symbol: symbol)}
        end
      end

      field :market_status
      field :last_traded_exchange
      field :symbol
      field :last_traded_timestamp, :time
      field :last_trade, :decimal
      field :bid, :decimal
      field :ask, :decimal
      field :prior_close, :decimal
      field :open, :decimal
      field :high, :decimal
      field :low, :decimal
      field :points_change, :decimal
      field :percentage_change, :decimal
      field :out_of_market_price, :decimal
      field :out_of_market_quantity, :integer
      field :out_of_market_surplus, :integer
      field :volume, :integer
    end
  end
end
