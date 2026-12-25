require 'set'

# problem 1

input = File.read('06.input')

banks = input.split(' ').map(&:to_i)
cycle = 0
seen = Set.new

while !seen.include?(banks)
  seen.add(banks)
  cycle += 1

  max = -1
  bank_i = nil
  banks.each.with_index do |v, i|
    if v > max
      bank_i = i
      max = v
    end
  end

  to_spread = banks[bank_i]
  banks[bank_i] = 0

  to_spread_i = bank_i
  while to_spread > 0
    to_spread_i += 1
    banks[to_spread_i % banks.count] += 1
    to_spread -= 1
  end
end

puts cycle

# problem 2

looking_for = banks.dup

cycle = 0

begin
  cycle += 1

  max = -1
  bank_i = nil
  banks.each.with_index do |v, i|
    if v > max
      bank_i = i
      max = v
    end
  end

  to_spread = banks[bank_i]
  banks[bank_i] = 0

  to_spread_i = bank_i
  while to_spread > 0
    to_spread_i += 1
    banks[to_spread_i % banks.count] += 1
    to_spread -= 1
  end
end until banks == looking_for

puts cycle
