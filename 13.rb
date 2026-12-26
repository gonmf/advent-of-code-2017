# problem 1

input = File.read('13.input')

max_layer = 0
scanners = {}

input.split("\n").each do |line|
  nr, range = line.split(': ').map(&:to_i)
  max_layer = [max_layer, nr].max
  scanners[nr] = [range, 2 + (range - 2) * 2]
end

packet_layer = -1

total_severity = 0

while packet_layer <= max_layer
  packet_layer += 1

  current_scanner = scanners[packet_layer]
  if current_scanner && (packet_layer % current_scanner[1]) == 0
    severity = packet_layer * current_scanner[0]
    total_severity += severity
  end
end

puts total_severity

# problem 2

delay = 0
caught = true

while caught
  delay += 1

  packet_layer = -1

  caught = false

  while packet_layer <= max_layer
    packet_layer += 1

    current_scanner = scanners[packet_layer]
    if current_scanner && ((packet_layer + delay) % current_scanner[1]) == 0
      caught = true
      break
    end
  end
end

puts delay
