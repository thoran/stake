# Stake/API.rb
# Stake::API

module Stake
  class API

    BASE_URL = 'https://global-prd-api.hellostake.com/api'

    class << self
      def brokerage_url(order_amount:)
        raise "Although the method name is shared, ASX and NYSE have different BASE_URLs for this."
      end

      def cancel_order_url(order_id:)
        raise "Although the method name is shared, ASX and NYSE have different BASE_URLs for this."
      end

      def create_session_url
        "#{BASE_URL}/sessions/v2/createSession"
      end

      def fund_details_url
        "#{BASE_URL}/fund/details"
      end

      def get_account_balance_url
        "#{BASE_URL}/cma/getAccountBalance"
      end

      def market_status_url
        raise "Although the method name is shared, ASX and NYSE have different BASE_URLs for this."
      end

      def user_url
        "#{BASE_URL}/user"
      end
    end # class << self

  end
end
