# Stake/ASX/Transaction.rb
# Stake::ASX::Transaction

require_relative '../ResponseObject'

class Stake
  module ASX
    class Transaction < ResponseObject
      class << self
        def all(client: nil, session_token: nil, status: nil, action: nil, sort: nil, size: nil)
          client_for(client, session_token).asx_transactions(status: status, action: action, sort: sort, size: size, paginate: true).collect{|transaction| from(transaction)}
        end
      end

      field :id
      field :side
      field :amount, :decimal
      field :currency
      field :action
      field :reference
      field :user_id
      field :status
      field :approved_by
      field :customer_fee, :decimal
      field :treasury_status
      field :speed
      field :customer_fee_id
      field :revenue_status
      field :plan_id
      field :run_id
      field :payment_source_id
      field :payment_flow_type
      field :payer_name
      field :channel
      field :idempotency_key
      field :bank_provider
      field :bank_account_id
      field :inserted_at, :time
      field :updated_at, :time
      field :metadata do
        field :deposit_rail
      end
    end
  end
end
