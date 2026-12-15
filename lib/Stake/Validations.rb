# Stake/Validations.rb
# Stake::Validations

class Stake
  module Validations
    private

    def validate_args(args)
      missing_args = []
      args.each do |arg_name, value|
        missing_args << arg_name unless value
      end
      return if missing_args.empty?
      aggregate_error = missing_args.join(', ')
      copula = missing_args.count > 1 ? 'are' : 'is'
      raise ArgumentError, "#{aggregate_error} #{copula} missing."
    end
  end
end
