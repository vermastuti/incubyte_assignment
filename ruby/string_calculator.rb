class StringCalculator
    def add(numbers)
        return 0 if numbers.empty?

        numbers_list = numbers.split(/[\n,]/)

        ans = 0
        numbers_list.each do |num|
            ans += num.to_i
        end

        return ans

    end
end
