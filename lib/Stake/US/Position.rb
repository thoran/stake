# Stake/US/Position.rb
# Stake::US::Position

require_relative '../ResponseObject'

class Stake
  module US
    class Position < ResponseObject
      attribute :unrealized_day_pl_percent, :decimal, key: 'unrealizedDayPLPercent'
      attribute :symbol
      attribute :encoded_name
      attribute :unrealized_day_pl, :decimal, key: 'unrealizedDayPL'
      attribute :instrument_id, key: 'instrumentID'
      attribute :stake_instrument_id
      attribute :open_qty, :decimal
      attribute :prior_close, :decimal
      attribute :avg_price, :decimal
      attribute :side
      attribute :cost_basis, :decimal
      attribute :mkt_price, :decimal
      attribute :market_value, :decimal
      attribute :unrealized_pl, :decimal, key: 'unrealizedPL'
      attribute :available_for_trading_qty, :decimal
      attribute :name
      attribute :category
      attribute :url_image
      attribute :bid_price, :decimal
      attribute :ask_price, :decimal
      attribute :return_on_stock, :decimal
      attribute :last_trade, :decimal
      attribute :daily_return_value, :decimal
      attribute :yearly_return_value, :decimal
      attribute :yearly_return_percentage, :decimal
      attribute :period
      attribute :exchange
    end
  end
end
