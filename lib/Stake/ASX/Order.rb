# Stake/ASX/Order.rb
# Stake::ASX::Order

require_relative '../ResponseObject'

class Stake
  module ASX
    class Order < ResponseObject
      class << self
        def all(client: nil, session_token: nil)
          client_for(client, session_token).asx_orders.collect{|order| from(order)}
        end
      end

      attribute :id
      attribute :broker
      attribute :broker_order_id
      attribute :broker_order_version_id
      attribute :broker_instruction_id
      attribute :broker_instruction_version_id
      attribute :user_id
      attribute :instrument_id
      attribute :instrument_code
      attribute :side
      attribute :limit_price, :decimal
      attribute :trigger_price, :decimal
      attribute :trailing_percentage, :decimal
      attribute :validity
      attribute :validity_date
      attribute :type
      attribute :placed_timestamp, :time
      attribute :completed_timestamp, :time
      attribute :expires_at, :time
      attribute :expected_cancellation_date
      attribute :last_filled_at, :time
      attribute :order_status
      attribute :order_completion_type
      attribute :filled_units, :integer
      attribute :average_price, :decimal
      attribute :units_remaining, :integer
      attribute :units_requested, :integer
      attribute :estimated_brokerage, :decimal
      attribute :estimated_exchange_fees, :decimal
      attribute :cancellation_event_sent
      attribute :brokerage_discount, :decimal
      attribute :pending_brokerage, :decimal
      attribute :charged_brokerage, :decimal
      attribute :fc_placement_attempts
      attribute :allow_awaiting_trigger
      attribute :cancellation_reason
      attribute :cancellation_detail
      attribute :amount_cash, :decimal
      attribute :scheduled_for
      attribute :run_id
      attribute :plan_id
      attribute :origin
      attribute :current_execution_price, :decimal
      attribute :contract_note
      attribute :anchor_price, :decimal
      attribute :terminal
      attribute :fin_clear_identifier
      attribute :one_time_market_order
      attribute :stake_managed
    end
  end
end
