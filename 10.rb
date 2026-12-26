# problem 1

input = File.read('10.input')


lengths = input.strip.split(',').map(&:to_i)

def knot_hash(lengths, rounds = 1)
  list = (0..255).to_a
  current_position = 0
  skip_size = 0

  (0...rounds).each do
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

  list
end

list = knot_hash(lengths)

puts list[0] * list[1]

# problem 2

lengths = input.strip.chars.map { |c| c.ord } + [17, 31, 73, 47, 23]

list = knot_hash(lengths, 64)
dense = ''

list.each_slice(16) do |slice|
  xor = 0

  slice.each do |v|
    xor = v ^ xor
  end

  dense += xor.to_s(16).rjust(2, '0')
end

puts dense
