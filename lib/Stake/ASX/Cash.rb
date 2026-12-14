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

      attribute :settled_cash, :decimal
      attribute :posted_balance, :decimal
      attribute :trade_settlement, :decimal
      attribute :buying_power, :decimal
      attribute :pending_buys, :decimal
      attribute :pending_bids, :decimal
      attribute :settlement_hold, :decimal
      attribute :pending_withdrawals, :decimal
      attribute :cash_available_for_withdrawal, :decimal
      attribute :cash_available_for_withdrawal_raw, :decimal
      attribute :cash_available_for_transfer, :decimal
      attribute :cash_available_for_withdrawal_hold, :decimal
      attribute :clearing_cash, :decimal
      attribute :cash_available_for_express_withdrawal, :decimal
    end
  end
end
