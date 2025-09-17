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
        numbers_list.each do |num|
            ans += num.to_i
        end

        return ans

    end
end
