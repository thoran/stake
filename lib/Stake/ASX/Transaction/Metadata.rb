# Stake/ASX/Transaction/Metadata.rb
# Stake::ASX::Transaction::Metadata

require_relative '../../ResponseObject'

class Stake
  module ASX
    class Transaction < ResponseObject
      class Metadata < ResponseObject
        attribute :deposit_rail
      end
    end
  end
end
