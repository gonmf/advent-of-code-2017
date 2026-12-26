require 'set'

# problem 1

input = File.read('12.input')

groups = []

input.split("\n").each do |line|
  left, right = line.split(' <-> ')
  left = left.to_i
  right = right.split(', ').map(&:to_i)

  programs = [left, *right]

  groupless = programs.select { |p| !groups.any? { |g| g.include?(p) } }
  ingroups_i = programs.map { |p| groups.find_index { |g| g.include?(p) } }.select { |v| !v.nil? }.uniq

  if ingroups_i.count == 0
    new_group = Set.new
    groupless.each do |p|
      new_group.add(p)
    end
    groups.push(new_group)
  elsif ingroups_i.count == 1
    g_0 = groups[ingroups_i[0]]
    groupless.each do |p|
      g_0.add(p)
    end
  elsif ingroups_i.count > 1
    ingroups_i = ingroups_i.sort.reverse

    g_0 = groups[ingroups_i[0]]
    groupless.each do |p|
      g_0.add(p)
    end

    ingroups_i.each.with_index do |g_i, i|
      next if i == 0

      g = groups[g_i]
      g.to_a.each do |p|
        g_0.add(p)
      end

      groups.delete_at(g_i)
    end
  end
end

puts groups.find { |g| g.include?(0) }.count

# problem 2

puts groups.count
