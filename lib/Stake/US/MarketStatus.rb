# Stake/US/MarketStatus.rb
# Stake::US::MarketStatus

require_relative '../ResponseObject'
require_relative './MarketStatus/Response'

class Stake
  module US
    class MarketStatus < ResponseObject
      class << self
        def find(client: nil, session_token: nil)
          from(client_for(client, session_token).utils_market_status)
        end
      end

      attribute :response, Response
    end
  end
end
