import re

class StringCalculator:
    def __init__(self):
        pass

    def add(self, numbers: str) -> int:
        if not numbers:
            return 0
        
        numbers_list = re.split(r"[\n,]", numbers)

        ans = 0
        for num in numbers_list:
            if num.strip():
                ans += int(num)

        return ans