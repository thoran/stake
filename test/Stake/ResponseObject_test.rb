# test/Stake/ResponseObject_test.rb

require_relative '../helper'

describe Stake::ResponseObject do
  def thing_class
    Class.new(Stake::ResponseObject) do
      field :instrument_code
      field :order_id, key: 'orderID'
      field :price, :decimal
      field :units, :integer
      field :placed_at, :time
    end
  end

  describe ".from" do
    it "reads each attribute from its name in camel case" do
      _(thing_class.from({'instrumentCode' => 'ABC'}).instrument_code).must_equal('ABC')
    end

    it "reads an attribute from the key given" do
      _(thing_class.from({'orderID' => 'order-1'}).order_id).must_equal('order-1')
    end

    it "leaves an attribute nil, where its key isn't sent" do
      _(thing_class.from({}).instrument_code).must_be_nil
    end
  end

  describe ".new" do
    it "names the attributes it doesn't have" do
      error = _{thing_class.new(colour: 'red', size: 1)}.must_raise(ArgumentError)
      _(error.message).must_match(/has no colour, size\.\z/)
    end
  end

  describe "#raw" do
    it "is the response, with every key, known or not" do
      _(thing_class.from({'instrumentCode' => 'ABC', 'unknown' => 1}).raw).must_equal({'instrumentCode' => 'ABC', 'unknown' => 1})
    end
  end

  describe "a nested object" do
    def part_class
      Class.new(Stake::ResponseObject) do
        field :name
      end
    end

    def whole_class(part_class)
      Class.new(Stake::ResponseObject) do
        field :part, part_class
        field :parts, part_class
      end
    end

    it "is made from a Hash, or from each Hash in an Array, as the class given" do
      whole = whole_class(part_class).from({'part' => {'name' => 'A'}, 'parts' => [{'name' => 'B'}, {'name' => 'C'}]})
      _(whole.part.name).must_equal('A')
      _(whole.part.raw).must_equal({'name' => 'A'})
      _(whole.parts.collect(&:name)).must_equal(['B', 'C'])
    end

    it "is of a class made from the block given, and named for the field" do
      whole_class = Class.new(Stake::ResponseObject) do
        field :spare_part do
          field :name
        end
      end
      whole = whole_class.from({'sparePart' => {'name' => 'A'}})
      _(whole.spare_part).must_be_instance_of(whole_class::SparePart)
      _(whole.spare_part.name).must_equal('A')
    end
  end

  describe "a value" do
    it "is as sent, where given no type" do
      _(thing_class.from({'instrumentCode' => 'ABC'}).instrument_code).must_equal('ABC')
    end

    it "is a BigDecimal, where a decimal, from a String or a Float" do
      _(thing_class.from({'price' => '1.10'}).price).must_equal(BigDecimal('1.1'))
      _(thing_class.from({'price' => 1.1}).price).must_equal(BigDecimal('1.1'))
      _(thing_class.from({'price' => 1.1}).price).must_be_kind_of(BigDecimal)
    end

    it "is an Integer, where an integer" do
      _(thing_class.from({'units' => '12'}).units).must_equal(12)
    end

    it "is a Time, where a time, from a String, or epoch seconds or milliseconds" do
      _(thing_class.from({'placedAt' => '2026-01-02T03:04:05Z'}).placed_at).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      _(thing_class.from({'placedAt' => 1767323045}).placed_at).must_equal(Time.utc(2026, 1, 2, 3, 4, 5))
      _(thing_class.from({'placedAt' => 1767323045123}).placed_at).must_equal(Time.utc(2026, 1, 2, 3, 4, 5) + 0.123r)
    end

    it "is nil, where nil or empty" do
      _(thing_class.from({'units' => ''}).units).must_be_nil
      _(thing_class.from({'price' => nil}).price).must_be_nil
    end
  end
end
