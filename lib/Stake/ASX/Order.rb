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

      field :id
      field :broker
      field :broker_order_id
      field :broker_order_version_id
      field :broker_instruction_id
      field :broker_instruction_version_id
      field :user_id
      field :instrument_id
      field :instrument_code
      field :side
      field :limit_price, :decimal
      field :trigger_price, :decimal
      field :trailing_percentage, :decimal
      field :validity
      field :validity_date
      field :type
      field :placed_timestamp, :time
      field :completed_timestamp, :time
      field :expires_at, :time
      field :expected_cancellation_date
      field :last_filled_at, :time
      field :order_status
      field :order_completion_type
      field :filled_units, :integer
      field :average_price, :decimal
      field :units_remaining, :integer
      field :units_requested, :integer
      field :estimated_brokerage, :decimal
      field :estimated_exchange_fees, :decimal
      field :cancellation_event_sent
      field :brokerage_discount, :decimal
      field :pending_brokerage, :decimal
      field :charged_brokerage, :decimal
      field :fc_placement_attempts
      field :allow_awaiting_trigger
      field :cancellation_reason
      field :cancellation_detail
      field :amount_cash, :decimal
      field :scheduled_for
      field :run_id
      field :plan_id
      field :origin
      field :current_execution_price, :decimal
      field :contract_note
      field :anchor_price, :decimal
      field :terminal
      field :fin_clear_identifier
      field :one_time_market_order
      field :stake_managed
    end
  end
end
