# test/Stake/ASX/Trade_test.rb

require_relative '../../helper'

describe Stake::ASX::Trade do
  def url
    'https://api2.prd.hellostake.com/api/asx/orders/tradeActivity'
  end

  describe ".all" do
    it "loads every page of the trades, in the ASX's own terms" do
      stub_request(:get, url).with(query: {'page' => '0'}).to_return(body: JSON.dump({'items' => [{'brokerOrderId' => 1, 'units' => 10, 'effectivePrice' => 1.6, 'contractNoteNumbers' => ['n-1']}], 'hasNext' => true}))
      stub_request(:get, url).with(query: {'page' => '1'}).to_return(body: JSON.dump({'items' => [{'brokerOrderId' => 2, 'executionDateTime' => '2026-01-02T03:04:05Z'}], 'hasNext' => false}))
      trades = Stake::ASX::Trade.all(session_token: 'token-1')
      _(trades.collect(&:broker_order_id)).must_equal([1, 2])
      _(trades.first.units).must_equal(10)
      _(trades.first.effective_price).must_equal(BigDecimal('1.6'))
      _(trades.first.contract_note_numbers).must_equal(['n-1'])
      _(trades.last.execution_date_time).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
    end

    it "sends the sort and size given" do
      stub_request(:get, url).with(query: {'sort' => 'completedTimestamp,desc', 'size' => '50', 'page' => '0'}).to_return(body: JSON.dump({'items' => [], 'hasNext' => false}))
      _(Stake::ASX::Trade.all(session_token: 'token-1', sort: 'completedTimestamp,desc', size: 50)).must_equal([])
    end
  end
end
