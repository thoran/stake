# test/Stake/ASX/Cash_test.rb

require_relative '../../helper'

describe Stake::ASX::Cash do
  describe ".find" do
    it "loads the cash, in the ASX's own terms" do
      stub_request(:get, 'https://api2.prd.hellostake.com/api/asx/cash').to_return(body: JSON.dump({'postedBalance' => 10.5, 'settledCash' => 8.0, 'cashAvailableForWithdrawalRaw' => 7.25}))
      cash = Stake::ASX::Cash.find(session_token: 'token-1')
      _(cash.posted_balance).must_equal(BigDecimal('10.5'))
      _(cash.settled_cash).must_equal(BigDecimal('8'))
      _(cash.cash_available_for_withdrawal_raw).must_equal(BigDecimal('7.25'))
    end
  end
end
