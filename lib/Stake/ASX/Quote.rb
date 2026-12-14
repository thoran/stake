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

      attribute :market_status
      attribute :last_traded_exchange
      attribute :symbol
      attribute :last_traded_timestamp, :time
      attribute :last_trade, :decimal
      attribute :bid, :decimal
      attribute :ask, :decimal
      attribute :prior_close, :decimal
      attribute :open, :decimal
      attribute :high, :decimal
      attribute :low, :decimal
      attribute :points_change, :decimal
      attribute :percentage_change, :decimal
      attribute :out_of_market_price, :decimal
      attribute :out_of_market_quantity, :integer
      attribute :out_of_market_surplus, :integer
      attribute :volume, :integer
    end
  end
end
