# test/Stake/ASX/Transaction_test.rb

require_relative '../../helper'

describe Stake::ASX::Transaction do
  def url
    'https://api2.prd.hellostake.com/api/asx/transactions'
  end

  describe ".all" do
    it "loads every page of the transactions, in the ASX's own terms" do
      stub_request(:get, url).with(query: {'page' => '0'}).to_return(body: JSON.dump({'items' => [{'reference' => 'r-1', 'side' => 'DEBIT', 'amount' => 100.0, 'action' => 'WITHDRAWAL', 'metadata' => {'depositRail' => 'rail'}}], 'hasNext' => true}))
      stub_request(:get, url).with(query: {'page' => '1'}).to_return(body: JSON.dump({'items' => [{'reference' => 'r-2', 'insertedAt' => '2026-01-02T03:04:05Z'}], 'hasNext' => false}))
      transactions = Stake::ASX::Transaction.all(session_token: 'token-1')
      _(transactions.collect(&:reference)).must_equal(['r-1', 'r-2'])
      _(transactions.first.side).must_equal('DEBIT')
      _(transactions.first.amount).must_equal(BigDecimal('100'))
      _(transactions.first.action).must_equal('WITHDRAWAL')
      _(transactions.first.metadata.deposit_rail).must_equal('rail')
      _(transactions.last.inserted_at).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
    end

    it "sends the status, action, sort, and size given" do
      query = {'status' => 'RECONCILED', 'action' => 'DEPOSIT', 'sort' => 'insertedAt,desc', 'size' => '50', 'page' => '0'}
      stub_request(:get, url).with(query: query).to_return(body: JSON.dump({'items' => [], 'hasNext' => false}))
      _(Stake::ASX::Transaction.all(session_token: 'token-1', status: 'RECONCILED', action: 'DEPOSIT', sort: 'insertedAt,desc', size: 50)).must_equal([])
    end
  end
end
