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

      attribute :cash_balance, :decimal
      attribute :cash_available_for_withdrawal, :decimal
      attribute :cash_available_for_transfer, :decimal
      attribute :cash_available_for_trade, :decimal
      attribute :pending_withdrawal_amount, :decimal
      attribute :pending_funding_amount, :decimal
      attribute :unsettled_sells_amount, :decimal
      attribute :pending_orders_amount, :decimal
      attribute :liquid_cash, :decimal
      attribute :transfer_hold_amount, :decimal
      attribute :cash_available_for_express_withdrawal, :decimal
    end
  end
end
