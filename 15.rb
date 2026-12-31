# problem 1

input = File.read('15.input')

generators = input.split("\n").map { |s| s.split('with ')[1].to_i }
generator_a = generators[0]
generator_b = generators[1]
factor_a = 16807
factor_b = 48271
total = 0

(0...40_000_000).each do
  generator_a = (generator_a * factor_a) % 2147483647
  generator_b = (generator_b * factor_b) % 2147483647

  if (generator_a & 0xffff) == (generator_b & 0xffff)
    total += 1
  end
end

puts total

# problem 2

generators = input.split("\n").map { |s| s.split('with ')[1].to_i }
generator_a = generators[0]
generator_b = generators[1]
factor_a = 16807
factor_b = 48271
total = 0

(0...5_000_000).each do
  begin
    generator_a = (generator_a * factor_a) % 2147483647
  end until (generator_a % 4) == 0
  begin
    generator_b = (generator_b * factor_b) % 2147483647
  end until (generator_b % 8) == 0

  if (generator_a & 0xffff) == (generator_b & 0xffff)
    total += 1
  end
end

puts total
