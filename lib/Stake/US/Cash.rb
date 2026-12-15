# Stake/US/Cash.rb
# Stake::US::Cash

require_relative '../ResponseObject'

class Stake
  module US
    class Cash < ResponseObject
      class << self
        def find(client: nil, session_token: nil)
          from(client_for(client, session_token).users_accounts_cash)
        end
      end

      field :cash_balance, :decimal
      field :cash_available_for_withdrawal, :decimal
      field :cash_available_for_transfer, :decimal
      field :cash_available_for_trade, :decimal
      field :pending_withdrawal_amount, :decimal
      field :pending_funding_amount, :decimal
      field :unsettled_sells_amount, :decimal
      field :pending_orders_amount, :decimal
      field :liquid_cash, :decimal
      field :transfer_hold_amount, :decimal
      field :cash_available_for_express_withdrawal, :decimal
    end
  end
end
