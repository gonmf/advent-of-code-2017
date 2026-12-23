# problem 1

input = File.read('05.input')

instructions = input.split("\n").map(&:to_i)
idx = 0
steps = 0

while idx >= 0 && idx < instructions.count
  steps += 1

  instruction = instructions[idx]
  instructions[idx] += 1

  idx += instruction
end

puts steps

# problem 2

instructions = input.split("\n").map(&:to_i)
idx = 0
steps = 0

while idx >= 0 && idx < instructions.count
  steps += 1

  instruction = instructions[idx]
  instructions[idx] += instruction >= 3 ? -1 : 1

  idx += instruction
end

puts steps
