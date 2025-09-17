import pytest
from string_calculator import StringCalculator


class TestCases:

    def setup_method(self):
        self.calculator = StringCalculator()

    def test_empty_string(self):
        assert self.calculator.add("") == 0

    def test_single_number_input(self):
        assert self.calculator.add("1") == 1
        assert self.calculator.add("99") == 99

    def test_input_with_two_numbers(self):
        assert self.calculator.add("1,2") == 3
        assert self.calculator.add("99, ,100") == 199

    def test_multiple_numbers(self):
        assert self.calculator.add("1,2,3,4,5") == 15
        assert self.calculator.add("90, 91, 99, 100, 101") == 481
    
    def test_newline_delimiter(self):
        assert self.calculator.add("1\n2\n3") == 6
        assert self.calculator.add("1\n2,3") == 6
        assert self.calculator.add("1,2\n3") == 6
    
    def test_different_delimiters_pass(self):
        assert self.calculator.add("//;\n1;2") == 3
        assert self.calculator.add("//$\n1$2") == 3
        assert self.calculator.add("//*\n1*2*3") == 6
        assert self.calculator.add("//,\n1,2,3") == 6
        assert self.calculator.add("// \n1 2 3 4") == 10

    def test_different_delimiters_fail(self):
        with pytest.raises(ValueError):
            self.calculator.add("//|\n1|2\n3,4")

    def test_negative_numbers(self):
        with pytest.raises(ValueError, match="negative numbers not allowed -1"):
            self.calculator.add("1,-1,2")

    def test_multiple_negative_numbers(self):
        with pytest.raises(ValueError, match="negative numbers not allowed -1,-2,-9"):
            self.calculator.add("1,9,-1,4,5,-2,-9")
    
    def test_newline_delimiter_with_negative_numbers(self):
        with pytest.raises(ValueError, match="negative numbers not allowed -1,-2,-3"):
            self.calculator.add("1\n2,3\n-1,-2\n-3")

    def test_different_delimiters_with_negative_numbers(self):
        with pytest.raises(ValueError, match="negative numbers not allowed -1,-2,-3"):
            self.calculator.add("//;\n1;2;-1;-2;-3;6;5;9")