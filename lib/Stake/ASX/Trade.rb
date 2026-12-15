# Stake/ASX/Trade.rb
# Stake::ASX::Trade

require_relative '../ResponseObject'

class Stake
  module ASX
    class Trade < ResponseObject
      class << self
        def all(client: nil, session_token: nil, sort: nil, size: nil)
          client_for(client, session_token).asx_orders_trade_activity(sort: sort, size: size, paginate: true).collect{|trade| from(trade)}
        end
      end

      field :broker_order_id
      field :instrument_code
      field :type
      field :side
      field :limit_price, :decimal
      field :average_price, :decimal
      field :trigger_price, :decimal
      field :completed_timestamp, :time
      field :placed_timestamp, :time
      field :order_status
      field :order_completion_type
      field :consideration, :decimal
      field :effective_price, :decimal
      field :units, :integer
      field :user_brokerage_fees, :decimal
      field :execution_date
      field :execution_date_time, :time
      field :contract_note_received
      field :contract_note_number
      field :contract_note_numbers
      field :ipo_placement_type
      field :run_id
      field :plan_id
      field :origin
    end
  end
end
