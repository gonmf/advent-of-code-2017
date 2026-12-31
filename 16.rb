# problem 1

input = File.read('16.input')

queue = (0...16).to_a.map { |i| ('a'.ord + i).chr }
moves = input.split(',')

moves.each do |move|
  if move[0] == 's'
    shift = move.slice(1, move.size).to_i
    queue = queue.slice(queue.size - shift, queue.size) + queue.slice(0, queue.size - shift)
  elsif move[0] == 'x'
    a, b = move.slice(1, move.size).split('/').map(&:to_i)
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  else
    a, b = move.slice(1, move.size).split('/')
    a = queue.find_index { |c| c == a }
    b = queue.find_index { |c| c == b }
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  end
end

puts queue.join

# problem 2

idx = 0
last_pos = queue.join

while queue.join != last_pos || idx == 0
  move = moves[idx % moves.size]
  idx += 1

  if move[0] == 's'
    shift = move.slice(1, move.size).to_i
    queue = queue.slice(queue.size - shift, queue.size) + queue.slice(0, queue.size - shift)
  elsif move[0] == 'x'
    a, b = move.slice(1, move.size).split('/').map(&:to_i)
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  else
    a, b = move.slice(1, move.size).split('/')
    a = queue.find_index { |c| c == a }
    b = queue.find_index { |c| c == b }
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  end
end

to_run = ((1000000000 - 1) * moves.size) % idx
idx = 0

while idx < to_run
  move = moves[idx % moves.size]
  idx += 1

  if move[0] == 's'
    shift = move.slice(1, move.size).to_i
    queue = queue.slice(queue.size - shift, queue.size) + queue.slice(0, queue.size - shift)
  elsif move[0] == 'x'
    a, b = move.slice(1, move.size).split('/').map(&:to_i)
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  else
    a, b = move.slice(1, move.size).split('/')
    a = queue.find_index { |c| c == a }
    b = queue.find_index { |c| c == b }
    c = queue[a]
    queue[a] = queue[b]
    queue[b] = c
  end
end

puts queue.join
