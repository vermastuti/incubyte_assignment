require 'minitest/autorun'
require_relative 'string_calculator'

class TestStringCalculator < Minitest::Test
    def setup
        @calculator = StringCalculator.new
    end

    def test_empty_string
        assert_equal 0, @calculator.add("")
    end
end