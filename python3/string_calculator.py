import re
from typing import List

class StringCalculator:
    def __init__(self):
        pass

    def get_numbers(self, numbers: str) -> str:
        if numbers[:2] == "//":
            delimiter = numbers[2]
            numbers = numbers[4:]
        else:
            delimiter = ','

        numbers_list = re.split(f"[\n{delimiter}]", numbers)
        
        return numbers_list
    
    def process_addition(self, numbers_list: str):
        ans = 0
        neg = []
        for num in numbers_list:
            if num.strip():
                if int(num) < 0:
                    neg.append(num)
                    continue
                else:
                    ans += int(num)

        return ans, neg
    
    def add(self, numbers: str) -> int:
        if not numbers:
            return 0
        
        numbers_list = self.get_numbers(numbers)
        ans, neg = self.process_addition(numbers_list)

        if neg:
            raise ValueError(f'negative numbers not allowed {",".join(neg)}')

        return ans