class StringCalculator
    def add(numbers)
        return 0 if numbers.empty?

        if numbers.start_with?("//")
            delimiter = numbers[2]
            numbers = numbers[4..-1]

            if delimiter != ',' and numbers.include?(',')
                raise ArgumentError, "mixed delimiters not allowed"
            end
        else
            delimiter = ','
        end

        numbers_list = numbers.split(/[\n#{Regexp.escape(delimiter)}]/)

        return numbers_list[0].to_i if numbers_list.length == 1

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

        unless negatives.empty?
            raise ArgumentError, "negative numbers not allowed #{negatives.join(',')}"
        end

        return ans

    end
end
