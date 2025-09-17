import pytest
from string_calculator import StringCalculator


class TestCases:

    def setup_method(self):
        self.calculator = StringCalculator()

    def test_empty_string(self):
        assert self.calculator.add("") == 0
    