import re

class StringCalculator:
    def __init__(self):
        pass

    def add(self, numbers: str) -> int:
        if not numbers:
            return 0
        
        if numbers[:2] == "//":
            delimiter = numbers[2]
            numbers = numbers[4:]
        else:
            delimiter = ','
        
        numbers_list = re.split(f"[\n{delimiter}]", numbers)

        if len(numbers_list) == 1:
            return int(numbers_list[0])

        ans = 0
        neg = []
        for num in numbers_list:
            if num.strip():
                if int(num) < 0:
                    neg.append(num)
                    continue
                else:
                    ans += int(num)

        if neg:
            raise ValueError(f'negative numbers not allowed {",".join(neg)}')

        return ans