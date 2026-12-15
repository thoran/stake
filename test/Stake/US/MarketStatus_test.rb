# test/Stake/US/MarketStatus_test.rb

require_relative '../../helper'

describe Stake::US::MarketStatus do
  describe ".find" do
    it "loads the whole response, with its status nested within it" do
      response = {'response' => {'status' => {'current' => 'open'}}, 'unknown' => 1}
      stub_request(:get, 'https://api2.prd.hellostake.com/api/utils/marketStatus').to_return(body: JSON.dump(response))
      market_status = Stake::US::MarketStatus.find(session_token: 'token-1')
      _(market_status.response.status.current).must_equal('open')
      _(market_status.raw).must_equal(response)
    end
  end
end
