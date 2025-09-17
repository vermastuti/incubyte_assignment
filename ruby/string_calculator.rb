class StringCalculator

    def get_numbers(numbers)
        if numbers.start_with?("//")
            delimiter = numbers[2]
            numbers = numbers[4..-1]

            if delimiter != ',' && numbers.include?(',')
                raise ArgumentError, "mixed delimiters not allowed"
            end
        else
            delimiter = ','
        end

        numbers_list = numbers.split(/[\n#{Regexp.escape(delimiter)}]/)
        return numbers_list
    end
    
    def process_addition(numbers_list)
        ans = 0
        negatives = []

        numbers_list.each do |num|
            if !num.strip.empty?
                int_num = num.to_i
                if int_num < 0
                    negatives << num
                else
                    ans += int_num
                end
            end
        end

        return ans, negatives
    end

    def add(numbers)
        return 0 if numbers.empty?

        numbers_list = get_numbers(numbers)
        ans, negatives = process_addition(numbers_list)

        unless negatives.empty?
            raise ArgumentError, "negative numbers not allowed #{negatives.join(',')}"
        end

        return ans

    end
end
