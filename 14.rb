# problem 1

input = File.read('14.input')

key = input.strip

def knot_hash(lengths)
  list = (0..255).to_a
  current_position = 0
  skip_size = 0
  lengths += [17, 31, 73, 47, 23]

  (0...64).each do
    lengths.each do |length|
      if current_position + length < list.count
        selected = list.slice(current_position, length)
        reversed = selected.reverse
        list = list.slice(0, current_position) + reversed + list.slice(current_position + length, list.size)
      else
        selected_right = list.slice(current_position, list.size)
        selected_left = list.slice(0, length - selected_right.size)
        selected = (selected_right + selected_left).reverse
        selected_right = selected.slice(0, selected_right.size)
        selected_left = selected.slice(selected_right.size, selected.size)

        list = selected_left + list.slice(selected_left.size, list.size - selected_left.size - selected_right.size) + selected_right
      end

      current_position  = (current_position + length + skip_size) % list.count
      skip_size += 1
    end
  end

  dense = ''
  list.each_slice(16) do |slice|
    xor = 0

    slice.each do |v|
      xor = v ^ xor
    end

    dense += xor.to_s(16).rjust(2, '0')
  end
  dense
end

used = 0
map = []
visits = []

(0...128).each do |row|
  str = "#{key}-#{row}"
  hash = knot_hash(str.chars.map(&:ord))
  bitstr = hash.chars.map { |c| c.to_i(16).to_s(2).rjust(4, '0') }.join
  map.push(bitstr.chars.map { |c| c.to_i })
  visits.push(bitstr.chars.map { nil })
  used += bitstr.chars.count { |c| c == '1' }
end

puts used

# problem 2

def fill_in(map, visits, x, y)
  return if !visits[y][x].nil?

  visits[y][x] = 1

  [[-1, 0], [1, 0], [0, -1], [0, 1]].each do |diff|
    dx, dy = diff
    nx = x + dx
    ny = y + dy
    next if nx < 0 || ny < 0 || nx >= map.count || ny >= map.count
    next if map[y][x] != 1

    fill_in(map, visits, nx, ny)
  end
end

ids = 0

map.each.with_index do |row, y|
  row.each.with_index do |b, x|
    if b == 1 && visits[y][x].nil?
      fill_in(map, visits, x, y)
      ids += 1
    end
  end
end

puts ids
