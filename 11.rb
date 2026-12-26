# problem 1 & 2

input = File.read('11.input')

pos = [0, 0]
max_dist = 0

input.strip.split(',').each do |dir|
  x, y = pos

  case dir
  when 'ne'
    x += 0.5
    y -= 0.5
  when 'se'
    x += 0.5
    y += 0.5
  when 's'
    y += 1
  when 'sw'
    x -= 0.5
    y += 0.5
  when 'nw'
    x -= 0.5
    y -= 0.5
  when 'n'
    y -= 1
  end

  pos = [x, y]
  max_dist = [max_dist, x.abs + y.abs].max
end

puts pos.sum.to_i
puts max_dist.to_i
