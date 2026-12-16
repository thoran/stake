# test/Stake/US/EquityPositions_test.rb

require_relative '../../helper'

describe Stake::US::EquityPositions do
  describe ".find" do
    it "loads the equity positions, with what's sent beside them, in the US's own terms" do
      position = {'symbol' => 'ABC', 'openQty' => '1.5', 'unrealizedPL' => '-2.25', 'unrealizedDayPL' => '0.5', 'unrealizedDayPLPercent' => '1.2', 'instrumentID' => 'i-1', 'urlImage' => 'image'}
      stub_request(:get, 'https://api2.prd.hellostake.com/api/users/accounts/v2/equityPositions').to_return(body: JSON.dump({'equityPositions' => [position], 'equityValue' => 4.5, 'pricesOnly' => false, 'pageNum' => 0, 'hasNext' => false}))
      equity_positions = Stake::US::EquityPositions.find(session_token: 'token-1')
      _(equity_positions.equity_value).must_equal(BigDecimal('4.5'))
      _(equity_positions.prices_only).must_equal(false)
      _(equity_positions.page_num).must_equal(0)
      _(equity_positions.has_next).must_equal(false)
      position = equity_positions.equity_positions.first
      _(position).must_be_kind_of(Stake::US::Position)
      _(position.symbol).must_equal('ABC')
      _(position.open_qty).must_equal(BigDecimal('1.5'))
      _(position.unrealized_pl).must_equal(BigDecimal('-2.25'))
      _(position.unrealized_day_pl).must_equal(BigDecimal('0.5'))
      _(position.unrealized_day_pl_percent).must_equal(BigDecimal('1.2'))
      _(position.instrument_id).must_equal('i-1')
      _(position.url_image).must_equal('image')
    end
  end
end
