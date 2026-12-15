# Stake/ResponseObject.rb
# Stake::ResponseObject

require 'bigdecimal'
require 'time'

require_relative './Client'
require_relative './Validations'

class Stake
  class ResponseObject
    # An epoch time this large is in milliseconds, since in seconds it would be after the year 5000.
    MILLISECONDS_FROM = 10**11

    class << self
      include Validations

      def field(name, type = nil, key: camel_case(name), &block)
        type = const_set(class_name(name), Class.new(ResponseObject, &block)) if block
        fields[name] = {type: type, key: key}
        attr_reader(name)
      end

      def fields
        @fields ||= {}
      end

      def from(response)
        new(raw: response, **fields.to_h{|name, field| [name, converted(response[field[:key]], field[:type])]})
      end

      private

      def client_for(client, session_token)
        client || Client.new(session_token: session_token)
      end

      def camel_case(name)
        name.to_s.gsub(/_([a-z\d])/){$1.upcase}
      end

      def class_name(name)
        name.to_s.split('_').collect(&:capitalize).join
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
      unknown = values.keys - self.class.fields.keys
      raise ArgumentError, "#{self.class} has no #{unknown.join(', ')}." unless unknown.empty?
      @raw = raw
      values.each{|name, value| instance_variable_set("@#{name}", value)}
    end
  end
end
