# Stake/ResponseObject.rb
# Stake::ResponseObject

require 'bigdecimal'
require 'time'

require_relative './Client'
require_relative './Validations'
require_relative './ValueObject'

class Stake
  class ResponseObject < ValueObject
    # An epoch time this large is in milliseconds, since in seconds it would be after the year 5000.
    MILLISECONDS_FROM = 10**11

    class << self
      include Validations

      def attribute(name, type = nil, key: camel_case(name))
        super(name, type: type, key: key)
      end

      def from(response)
        new(raw: response, **attributes.to_h{|name, attribute| [name, converted(response[attribute[:key]], attribute[:type])]})
      end

      private

      def client_for(client, session_token)
        client || Client.new(session_token: session_token)
      end

      def camel_case(name)
        name.to_s.gsub(/_([a-z\d])/){$1.upcase}
      end

      def converted(value, type)
        return nil if value.nil? || value == ''
        case type
        when :decimal; BigDecimal(value.to_s)
        when :integer; Integer(value)
        when :time; time(value)
        when Class; nested(value, type)
        else value
        end
      end

      def nested(value, type)
        value.is_a?(Array) ? value.collect{|element| type.from(element)} : type.from(value)
      end

      def time(value)
        return Time.parse(value) if value.is_a?(String)
        value >= MILLISECONDS_FROM ? Time.at(0, value, :millisecond) : Time.at(value)
      end
    end

    attr_reader :raw

    private

    def initialize(raw: nil, **values)
      @raw = raw
      super(**values)
    end
  end
end
