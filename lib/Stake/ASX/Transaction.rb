# Stake/ASX/Transaction.rb
# Stake::ASX::Transaction

require_relative '../ResponseObject'
require_relative './Transaction/Metadata'

class Stake
  module ASX
    class Transaction < ResponseObject
      class << self
        def all(client: nil, session_token: nil, status: nil, action: nil, sort: nil, size: nil)
          client_for(client, session_token).asx_transactions(status: status, action: action, sort: sort, size: size, paginate: true).collect{|transaction| from(transaction)}
        end
      end

      attribute :id
      attribute :side
      attribute :amount, :decimal
      attribute :currency
      attribute :action
      attribute :reference
      attribute :user_id
      attribute :status
      attribute :approved_by
      attribute :customer_fee, :decimal
      attribute :treasury_status
      attribute :speed
      attribute :customer_fee_id
      attribute :revenue_status
      attribute :plan_id
      attribute :run_id
      attribute :payment_source_id
      attribute :payment_flow_type
      attribute :payer_name
      attribute :channel
      attribute :idempotency_key
      attribute :bank_provider
      attribute :bank_account_id
      attribute :inserted_at, :time
      attribute :updated_at, :time
      attribute :metadata, Metadata
    end
  end
end
