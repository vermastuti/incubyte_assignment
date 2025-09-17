require 'minitest/autorun'
require_relative 'string_calculator'

class TestStringCalculator < Minitest::Test
    def setup
        @calculator = StringCalculator.new
    end

end