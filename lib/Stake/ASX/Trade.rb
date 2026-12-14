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

      attribute :broker_order_id
      attribute :instrument_code
      attribute :type
      attribute :side
      attribute :limit_price, :decimal
      attribute :average_price, :decimal
      attribute :trigger_price, :decimal
      attribute :completed_timestamp, :time
      attribute :placed_timestamp, :time
      attribute :order_status
      attribute :order_completion_type
      attribute :consideration, :decimal
      attribute :effective_price, :decimal
      attribute :units, :integer
      attribute :user_brokerage_fees, :decimal
      attribute :execution_date
      attribute :execution_date_time, :time
      attribute :contract_note_received
      attribute :contract_note_number
      attribute :contract_note_numbers
      attribute :ipo_placement_type
      attribute :run_id
      attribute :plan_id
      attribute :origin
    end
  end
end
