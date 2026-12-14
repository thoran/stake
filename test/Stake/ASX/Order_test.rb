# test/Stake/ASX/Order_test.rb

require_relative '../../helper'

describe Stake::ASX::Order do
  describe ".all" do
    it "loads the orders, in the ASX's own terms" do
      order = {'id' => 'order-1', 'brokerOrderId' => 5, 'instrumentCode' => 'ABC', 'side' => 'BUY', 'type' => 'LIMIT', 'orderStatus' => 'OPEN', 'limitPrice' => 1.5, 'unitsRequested' => 10, 'estimatedBrokerage' => 3.0, 'placedTimestamp' => '2026-01-02T03:04:05Z', 'stakeManaged' => false}
      stub_request(:get, 'https://api2.prd.hellostake.com/api/asx/orders').to_return(body: JSON.dump([order]))
      order = Stake::ASX::Order.all(session_token: 'token-1').first
      _(order.id).must_equal('order-1')
      _(order.broker_order_id).must_equal(5)
      _(order.instrument_code).must_equal('ABC')
      _(order.side).must_equal('BUY')
      _(order.type).must_equal('LIMIT')
      _(order.order_status).must_equal('OPEN')
      _(order.limit_price).must_equal(BigDecimal('1.5'))
      _(order.units_requested).must_equal(10)
      _(order.estimated_brokerage).must_equal(BigDecimal('3'))
      _(order.placed_timestamp).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      _(order.stake_managed).must_equal(false)
    end
  end
end
