# problem 1

input = File.read('02.input')

puts input.split("\n").map { |row| row.split(' ').map(&:to_i).max - row.split(' ').map(&:to_i).min }.sum

# problem 2

def find_divisor(numbers)
  numbers.each do |n1|
    numbers.each do |n2|
      next if n2 >= n1

      if (n1 % n2) == 0
        return n1 / n2
      end
    end
  end
end

total = 0

input.split("\n").each do |row|
  numbers = row.split(' ').map(&:to_i).sort.reverse

  total += find_divisor(numbers)
end

puts total
