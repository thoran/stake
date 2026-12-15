# test/Stake/US/Transaction_test.rb

require_relative '../../helper'

describe Stake::US::Transaction do
  def url
    'https://api2.prd.hellostake.com/api/users/accounts/transactionHistory'
  end

  describe ".all" do
    it "loads the transaction history between from and to, in the US's own terms" do
      transaction = {'transactionType' => 'Buy', 'finTranTypeID' => 'SPUR', 'orderID' => 'order-1', 'tranAmount' => -50.0, 'timestamp' => '2026-01-02T03:04:05Z', 'symbol' => 'ABC'}
      stub_request(:post, url).to_return(body: JSON.dump([transaction]))
      transaction = Stake::US::Transaction.all(session_token: 'token-1', from: Time.utc(2026, 1, 1), to: Time.utc(2026, 2, 1)).first
      _(transaction.transaction_type).must_equal('Buy')
      _(transaction.fin_tran_type_id).must_equal('SPUR')
      _(transaction.order_id).must_equal('order-1')
      _(transaction.tran_amount).must_equal(BigDecimal('-50'))
      _(transaction.timestamp).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      assert_requested(:post, url, body: JSON.dump({'from' => Time.utc(2026, 1, 1).iso8601, 'to' => Time.utc(2026, 2, 1).iso8601}))
    end

    it "sends the limit, offset, and direction given" do
      stub_request(:post, url).to_return(body: JSON.dump([]))
      Stake::US::Transaction.all(session_token: 'token-1', from: Time.utc(2026, 1, 1), to: Time.utc(2026, 2, 1), limit: 50, offset: 100, direction: 'prev')
      assert_requested(:post, url, body: JSON.dump({'from' => Time.utc(2026, 1, 1).iso8601, 'to' => Time.utc(2026, 2, 1).iso8601, 'limit' => 50, 'offset' => 100, 'direction' => 'prev'}))
    end

    it "names from and to as missing, where not given" do
      error = _{Stake::US::Transaction.all(session_token: 'token-1')}.must_raise(ArgumentError)
      _(error.message).must_equal('from, to are missing.')
    end
  end
end
