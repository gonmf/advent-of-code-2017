# problem 1

input = File.read('04.input')

puts input.split("\n").select { |l| words = l.split(' '); words.count == words.uniq.count }.count

# problem 2

def anagram_form(str)
  str.chars.sort.join('')
end

puts input.split("\n").select { |l| words = l.split(' ').map { |s| anagram_form(s) }; words.count == words.uniq.count }.count
