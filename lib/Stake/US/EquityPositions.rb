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

      field :equity_positions, Position
      field :equity_value, :decimal
      field :prices_only
      field :page_num, :integer
      field :has_next
    end
  end
end
