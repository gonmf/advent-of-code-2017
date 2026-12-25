require 'set'

# problem 1

input = File.read('08.input')

instructions = input.split("\n").map do |line|
  register, operation, value, ifclause, ifregister, ifop, ifval = line.split(' ')
  [register, operation == 'inc' ? value.to_i : -value.to_i, ifregister, ifop, ifval.to_i]
end

idx = 0
highest = 0
registers = {}

while idx < instructions.count
  instruction = instructions[idx]
  idx += 1

  reg, val, ifreg, ifop, ifval = instruction

  rgval = registers[ifreg] || 0

  if (ifop == '>' && rgval > ifval) ||
    (ifop == '>=' && rgval >= ifval) ||
    (ifop == '<' && rgval < ifval) ||
    (ifop == '<=' && rgval <= ifval) ||
    (ifop == '==' && rgval == ifval) ||
    (ifop == '!=' && rgval != ifval)
    new_val = (registers[reg] || 0) + val
    registers[reg] = new_val
    highest = [highest, new_val].max
  end
end

puts registers.values.max
puts highest
