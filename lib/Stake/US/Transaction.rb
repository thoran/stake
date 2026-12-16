# Stake/US/Transaction.rb
# Stake::US::Transaction

require_relative '../ResponseObject'

class Stake
  module US
    class Transaction < ResponseObject
      class << self
        def all(client: nil, session_token: nil, from: nil, to: nil, limit: nil, offset: nil, direction: nil)
          validate_args(from: from, to: to)
          client_for(client, session_token).users_accounts_transaction_history(from: from, to: to, limit: limit, offset: offset, direction: direction).collect{|transaction| self.from(transaction)}
        end
      end

      attribute :transaction_type
      attribute :fin_tran_type_id, key: 'finTranTypeID'
      attribute :timestamp, :time
      attribute :tran_amount, :decimal
      attribute :fee_amount, :decimal
      attribute :order_id, key: 'orderID'
      attribute :symbol
      attribute :side
      attribute :text
      attribute :comment
      attribute :amount_per_share, :decimal
      attribute :tax_rate, :decimal
      attribute :reference
      attribute :reference_type
    end
  end
end
