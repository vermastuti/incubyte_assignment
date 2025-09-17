require 'minitest/autorun'
require_relative 'string_calculator'

class TestStringCalculator < Minitest::Test
    def setup
        @calculator = StringCalculator.new
    end

    def test_empty_string
        assert_equal 0, @calculator.add("")
    end

    def test_single_number_input
        assert_equal 1, @calculator.add("1")
        assert_equal 99, @calculator.add("99")
    end

    def test_input_with_two_numbers
        assert_equal 3, @calculator.add("1, 2")
        assert_equal 199, @calculator.add("99, ,100")
    end

    def test_multiple_numbers
        assert_equal 15, @calculator.add("1,2,3,4,5")
        assert_equal 481, @calculator.add("90, 91, 99, 100, 101")
    end

    def test_newline_delimiter
        assert_equal 6, @calculator.add("1\n2\n3")
        assert_equal 6, @calculator.add("1\n2,3")
        assert_equal 6, @calculator.add("1,2\n3")
    end

    def test_different_delimiters_pass
        assert_equal 3, @calculator.add("//;\n1;2")
        assert_equal 3, @calculator.add("//$\n1$2")
        assert_equal 6, @calculator.add("//*\n1*2*3")
        assert_equal 6, @calculator.add("//,\n1,2,3")
        assert_equal 10, @calculator.add("// \n1 2 3 4")
    end

    def test_different_delimiters_fail
        error = assert_raises(ArgumentError) do
            @calculator.add("//|\n1|2\n3,4,5")
        end
    end

    def test_negative_numbers
        error = assert_raises(ArgumentError) do
            @calculator.add("1,-1,2")
        end
        assert_match(/negative numbers not allowed -1/, error.message)
    end

    def test_multiple_negative_numbers
        error = assert_raises(ArgumentError) do
            @calculator.add("1,9,-1,4,5,-2,-9")
        end
        assert_match(/negative numbers not allowed -1,-2,-9/, error.message)
    end

    def test_newline_delimiter_with_negative_numbers
        error = assert_raises(ArgumentError) do
            @calculator.add("1\n2,3\n-1,-2\n-3")
        end
        assert_match(/negative numbers not allowed -1,-2,-3/, error.message)
    end

    def test_different_delimiters_with_negative_numbers
        error = assert_raises(ArgumentError) do
            @calculator.add("//;\n1;2;-1;-2;-3;6;5;9")
        end
        assert_match(/negative numbers not allowed -1,-2,-3/, error.message)
    end
end