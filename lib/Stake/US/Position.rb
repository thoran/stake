# Stake/US/Position.rb
# Stake::US::Position

require_relative '../ResponseObject'

class Stake
  module US
    class Position < ResponseObject
      field :unrealized_day_pl_percent, :decimal, key: 'unrealizedDayPLPercent'
      field :symbol
      field :encoded_name
      field :unrealized_day_pl, :decimal, key: 'unrealizedDayPL'
      field :instrument_id, key: 'instrumentID'
      field :stake_instrument_id
      field :open_qty, :decimal
      field :prior_close, :decimal
      field :avg_price, :decimal
      field :side
      field :cost_basis, :decimal
      field :mkt_price, :decimal
      field :market_value, :decimal
      field :unrealized_pl, :decimal, key: 'unrealizedPL'
      field :available_for_trading_qty, :decimal
      field :name
      field :category
      field :url_image
      field :bid_price, :decimal
      field :ask_price, :decimal
      field :return_on_stock, :decimal
      field :last_trade, :decimal
      field :daily_return_value, :decimal
      field :yearly_return_value, :decimal
      field :yearly_return_percentage, :decimal
      field :period
      field :exchange
    end
  end
end
