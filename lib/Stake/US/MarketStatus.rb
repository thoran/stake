# Stake/US/MarketStatus.rb
# Stake::US::MarketStatus

require_relative '../ResponseObject'

class Stake
  module US
    class MarketStatus < ResponseObject
      class << self
        def find(client: nil, session_token: nil)
          from(client_for(client, session_token).utils_market_status)
        end
      end

      field :response do
        field :status do
          field :current
        end
      end
    end
  end
end
