# Stake/US/EquityPositions.rb
# Stake::US::EquityPositions

require_relative '../ResponseObject'
require_relative './Position'

class Stake
  module US
    class EquityPositions < ResponseObject
      class << self
        def find(client: nil, session_token: nil)
          from(client_for(client, session_token).users_accounts_v2_equity_positions)
        end
      end

      attribute :equity_positions, Position
      attribute :equity_value, :decimal
      attribute :prices_only
      attribute :page_num, :integer
      attribute :has_next
    end
  end
end
