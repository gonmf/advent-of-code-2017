# problem 1

input = File.read('03.input')

goal = input.strip.to_i

def rotate_left(dir)
  x, y = dir

  [y, -x]
end

i = 1
length = 1
turns_since_length_increase = 0
steps = 0
x = 0
y = 0
dir = [1, 0]

while i < goal
  i += 1
  steps += 1

  x = x + dir[0]
  y = y + dir[1]

  if steps == length
    steps = 0
    dir = rotate_left(dir)
    turns_since_length_increase += 1

    if turns_since_length_increase == 2
      turns_since_length_increase = 0
      length += 1
    end
  end
end

puts x.abs + y.abs

# problem 2

def sum_of_neighbors(written, x, y)
  res = 0
  (-1..1).each do |dx|
    (-1..1).each do |dy|
      next if dx == 0 && dy == 0

      val = written[[x + dx, y + dy]]
      res += val if !val.nil?
    end
  end
  res
end

written = { [0, 0] => 1 }

i = 1
length = 1
turns_since_length_increase = 0
steps = 0
x = 0
y = 0
dir = [1, 0]

while i < goal
  i += 1
  steps += 1

  x = x + dir[0]
  y = y + dir[1]

  sum = sum_of_neighbors(written, x, y)
  if sum > goal
    puts sum
    break
  end
  written[[x, y]] = sum

  if steps == length
    steps = 0
    dir = rotate_left(dir)
    turns_since_length_increase += 1

    if turns_since_length_increase == 2
      turns_since_length_increase = 0
      length += 1
    end
  end
end
