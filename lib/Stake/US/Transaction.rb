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

      field :transaction_type
      field :fin_tran_type_id, key: 'finTranTypeID'
      field :timestamp, :time
      field :tran_amount, :decimal
      field :fee_amount, :decimal
      field :order_id, key: 'orderID'
      field :symbol
      field :side
      field :text
      field :comment
      field :amount_per_share, :decimal
      field :tax_rate, :decimal
      field :reference
      field :reference_type
    end
  end
end
