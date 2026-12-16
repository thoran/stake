# test/Stake/US/Quote_test.rb

require_relative '../../helper'

describe Stake::US::Quote do
  def url
    'https://api.prd.hellostake.com/us/pricing/quotes/marketData'
  end

  def quote(symbol)
    {'symbol' => symbol, 'lastTrade' => 2.5, 'dailyReturnQuote' => 0.5, 'tradeTimestamp' => '2026-01-02T03:04:05Z', 'overnightBid' => 2.4, 'tradingStatus' => 'Trading', 'volume' => 200}
  end

  describe ".find" do
    it "loads the quote for one symbol, in the US's own terms" do
      stub_request(:post, url).to_return(body: JSON.dump([quote('ABC')]))
      quote = Stake::US::Quote.find(session_token: 'token-1', symbol: 'ABC')
      _(quote.symbol).must_equal('ABC')
      _(quote.last_trade).must_equal(BigDecimal('2.5'))
      _(quote.daily_return_quote).must_equal(BigDecimal('0.5'))
      _(quote.trade_timestamp).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      _(quote.overnight_bid).must_equal(BigDecimal('2.4'))
      _(quote.trading_status).must_equal('Trading')
      _(quote.volume).must_equal(200)
      assert_requested(:post, url, body: JSON.dump({'symbols' => ['ABC']}))
    end
  end

  describe ".all" do
    it "asks for every symbol at once" do
      stub_request(:post, url).to_return(body: JSON.dump([quote('ABC'), quote('DEF')]))
      _(Stake::US::Quote.all(session_token: 'token-1', symbols: ['ABC', 'DEF']).collect(&:symbol)).must_equal(['ABC', 'DEF'])
      assert_requested(:post, url, body: JSON.dump({'symbols' => ['ABC', 'DEF']}), times: 1)
    end
  end
end
