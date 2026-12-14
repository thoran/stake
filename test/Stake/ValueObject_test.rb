# test/Stake/ValueObject_test.rb

require_relative '../helper'

describe Stake::ValueObject do
  def thing_class
    Class.new(Stake::ValueObject) do
      attribute :name
      attribute :price
    end
  end

  describe ".attribute" do
    it "gives each attribute a reader" do
      _(thing_class.new(name: 'A').name).must_equal('A')
    end

    it "leaves an attribute not given nil" do
      _(thing_class.new.price).must_be_nil
    end
  end

  describe ".new" do
    it "names the attributes it doesn't have" do
      error = _{thing_class.new(colour: 'red', size: 1)}.must_raise(ArgumentError)
      _(error.message).must_match(/has no colour, size\.\z/)
    end
  end
end
