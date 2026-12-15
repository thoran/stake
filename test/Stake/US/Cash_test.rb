# test/Stake/US/Cash_test.rb

require_relative '../../helper'

describe Stake::US::Cash do
  describe ".find" do
    it "loads the cash, in the US's own terms" do
      stub_request(:get, 'https://api2.prd.hellostake.com/api/users/accounts/cash').to_return(body: JSON.dump({'cashBalance' => 20.5, 'unsettledSellsAmount' => 3.0}))
      cash = Stake::US::Cash.find(session_token: 'token-1')
      _(cash.cash_balance).must_equal(BigDecimal('20.5'))
      _(cash.unsettled_sells_amount).must_equal(BigDecimal('3'))
    end
  end
end
