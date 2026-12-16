# Stake/US/MarketStatus/Response.rb
# Stake::US::MarketStatus::Response

require_relative '../../ResponseObject'
require_relative './Response/Status'

class Stake
  module US
    class MarketStatus < ResponseObject
      class Response < ResponseObject
        attribute :status, Status
      end
    end
  end
end
