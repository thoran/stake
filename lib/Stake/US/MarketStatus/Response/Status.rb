# Stake/US/MarketStatus/Response/Status.rb
# Stake::US::MarketStatus::Response::Status

require_relative '../../../ResponseObject'

class Stake
  module US
    class MarketStatus < ResponseObject
      class Response < ResponseObject
        class Status < ResponseObject
          attribute :current
        end
      end
    end
  end
end
