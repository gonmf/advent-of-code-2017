# problem 1

input = File.read('09.input')

def score_groups(str, i, depth)
  score = depth
  reading_garbage = false

  while i < str.count
    i += 1

    if reading_garbage
      if str[i] == '>'
        reading_garbage = false
      end
      if str[i] == '!'
        i += 1
      end
      next
    end
    if str[i] == '{'
      subscore, continue_from = score_groups(str, i, depth + 1)
      score += subscore
      i = continue_from
      next
    end
    if str[i] == '}'
      return [score, i]
    end
    if str[i] == '<'
      reading_garbage = true
    end
  end

  [score, i]
end

total = 0

input.split("\n").each do |line|
  score, = score_groups(line.chars, 0, 1)
  total += score
end

puts total

# problem 2

def score_groups(str, i)
  score = 0
  reading_garbage = str[0] == '<'

  while i < str.count
    i += 1

    if reading_garbage
      if str[i] == '>'
        reading_garbage = false
      elsif str[i] == '!'
        i += 1
      else
        score += 1
      end
      next
    end
    if str[i] == '{'
      subscore, continue_from = score_groups(str, i)
      score += subscore
      i = continue_from
      next
    end
    if str[i] == '}'
      return [score, i]
    end
    if str[i] == '<'
      reading_garbage = true
    end
  end

  [score, i]
end

total = 0

input.split("\n").each do |line|
  score, = score_groups(line.chars, 0)
  total += score
end

puts total
