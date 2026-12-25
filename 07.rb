require 'set'

# problem 1

input = File.read('07.input')

node_names = Set.new
nodes = []

input.split("\n").each do |line|
  left, right = line.split(' -> ')
  name, weight = left.split(' ')
  weight = weight.sub('(', '').sub(')', '').to_i
  leafs = right.nil? ? [] : right.gsub(',', '').split(' ')

  node = { name: name, weight: weight, leafs: leafs, total: nil }
  nodes.push(node)
  node_names.add(name)
  leafs.each do |leaf|
    node_names.add(leaf)
  end
end

root_name = node_names.to_a.select { |name| !nodes.any? { |n| n[:leafs].include?(name) } }[0]
puts root_name

# problem 2

def fill_node_total(nodes, node)
  total = node[:weight]

  node[:leafs].each do |n|
    total += fill_node_total(nodes, nodes.find { |m| m[:name] == n })
  end

  node[:total] = total

  total
end

root_node = nodes.find { |n| n[:name] == root_name }
fill_node_total(nodes, root_node)

nodes.each do |node|
  name = node[:name]
  next if node[:leafs].count == 0

  node[:total] = node[:weight] + node[:leafs].map { |n| k = nodes.find { |m| m[:name] == n }; k[:total].nil? ? k[:weight] : k[:total] }.sum
end

def find_unbalanced(nodes, node, solution)
  subnodes = nodes.select { |n| node[:leafs].include?(n[:name]) }
  return if subnodes.count == 0

  groups = subnodes.group_by { |n| n[:total] }.to_a.map { |v| v[1] }

  if groups.count > 1
    sorted = groups.sort_by { |v| v.count }
    normal = sorted[1][0]
    exceptional = sorted[0][0]
    diff = exceptional[:weight] - exceptional[:total] + normal[:total]
    solution[0] = diff
  end

  groups.each do |group|
    group.each do |n|
      find_unbalanced(nodes, n, solution)
    end
  end
end

last_solution = [0]
find_unbalanced(nodes, root_node, last_solution)

puts last_solution
