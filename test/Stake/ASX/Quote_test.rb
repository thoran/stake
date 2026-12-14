# test/Stake/ASX/Quote_test.rb

require_relative '../../helper'

describe Stake::ASX::Quote do
  def url(symbol)
    "https://api2.prd.hellostake.com/api/asx/instrument/singleQuote/#{symbol}"
  end

  def quote(symbol)
    {'symbol' => symbol, 'marketStatus' => 'ACTIVE', 'lastTrade' => '1.50', 'pointsChange' => '0.25', 'percentageChange' => '20', 'lastTradedTimestamp' => 1767323045000, 'outOfMarketQuantity' => 7, 'volume' => 100}
  end

  describe ".find" do
    it "loads the quote for one symbol, in the ASX's own terms" do
      stub_request(:get, url('ABC')).to_return(body: JSON.dump(quote('ABC')))
      quote = Stake::ASX::Quote.find(session_token: 'token-1', symbol: 'ABC')
      _(quote.symbol).must_equal('ABC')
      _(quote.market_status).must_equal('ACTIVE')
      _(quote.last_trade).must_equal(BigDecimal('1.5'))
      _(quote.points_change).must_equal(BigDecimal('0.25'))
      _(quote.percentage_change).must_equal(BigDecimal('20'))
      _(quote.last_traded_timestamp).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      _(quote.out_of_market_quantity).must_equal(7)
      _(quote.volume).must_equal(100)
    end

    it "uses the client given" do
      stub_request(:get, url('ABC')).to_return(body: JSON.dump(quote('ABC')))
      Stake::ASX::Quote.find(client: Stake::Client.new(session_token: 'token-2'), symbol: 'ABC')
      assert_requested(:get, url('ABC'), headers: {'Stake-Session-Token' => 'token-2'})
    end
  end

  describe ".all" do
    it "asks once for each symbol" do
      stub_request(:get, url('ABC')).to_return(body: JSON.dump(quote('ABC')))
      stub_request(:get, url('DEF')).to_return(body: JSON.dump(quote('DEF')))
      _(Stake::ASX::Quote.all(session_token: 'token-1', symbols: ['ABC', 'DEF']).collect(&:symbol)).must_equal(['ABC', 'DEF'])
    end
  end
end
