# Stake/ASX/Cash.rb
# Stake::ASX::Cash

require_relative '../ResponseObject'

class Stake
  module ASX
    class Cash < ResponseObject
      class << self
        def find(client: nil, session_token: nil)
          from(client_for(client, session_token).asx_cash)
        end
      end

      field :settled_cash, :decimal
      field :posted_balance, :decimal
      field :trade_settlement, :decimal
      field :buying_power, :decimal
      field :pending_buys, :decimal
      field :pending_bids, :decimal
      field :settlement_hold, :decimal
      field :pending_withdrawals, :decimal
      field :cash_available_for_withdrawal, :decimal
      field :cash_available_for_withdrawal_raw, :decimal
      field :cash_available_for_transfer, :decimal
      field :cash_available_for_withdrawal_hold, :decimal
      field :clearing_cash, :decimal
      field :cash_available_for_express_withdrawal, :decimal
    end
  end
end
