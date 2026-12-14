# Stake/ValueObject.rb
# Stake::ValueObject

class Stake
  class ValueObject
    class << self
      def attribute(name, **options)
        attributes[name] = options
        attr_reader(name)
      end

      def attributes
        @attributes ||= {}
      end
    end

    private

    def initialize(**values)
      unknown = values.keys - self.class.attributes.keys
      raise ArgumentError, "#{self.class} has no #{unknown.join(', ')}." unless unknown.empty?
      values.each{|name, value| instance_variable_set("@#{name}", value)}
    end
  end
end
