# problem 1

input = File.read('01.input')

chars = input.strip.chars
puts chars.map.with_index { |c, i| c == chars[(i + 1) % chars.count] ? c.to_i : 0 }.sum

# problem 2

puts chars.map.with_index { |c, i| c == chars[(i + chars.count / 2) % chars.count] ? c.to_i : 0 }.sum
