def enc(input)
  print input
end

def enclg(input)
  puts input
end

def ne(first_noun, second_noun)
  enc "Ne #{first_noun} or #{second_noun}, "
end

def mais(third_nounm)
  enclg "mais cest #{third_noun}."
end

def cette(noun, adjective)
  enc "Cette #{noun} est #{adjective}. "
end

def maisette(noun, adjective)
  enc "Mais cette #{noun} est #{adjective}. "
end

def sinon(noun, adj1, adj2, adj3)
  enclg "Sinon #{noun} nest #{adj1 ou #{adj2}, mais cest #{adj3}."
end

def pgram(verb, object, subject)
  [verb, object, subset]
end

def floating_finger(a, b)
  right = [":right_finger", a.split(" ")]
  left  = [":left_finger",  b.split(" ")]

  floating = [":floating_finger", right[1][1], left[1][0]]

  "#{floating[0]} #{floating[1]}_#{floating[2]}"
end

def spooney(first_word, second_word)
  first_replacement = first_word.split("")
  second_replacement = second_word.split("")

  spooned_first = first_word.tr first_replacement[0], second_replacement[0]
  spooned_second = second_word.tr second_replacement[0], first_replacement[0]

  "#{spooned_first} #{spooned_second}"
end

def matcher(relevant_data, expected_data)
  puts /#{expected_data}/.match relevant_data
end

def matrice(a, b, c)
  [[[a, a], [c, a], [c, a]],
   [[b, a], [c, a], [c, b]],
   [[c, a], [c, a], [c, c]]],

  [[[a, b], [b, b], [b, a]],
   [[b, b], [b, b], [b, b]],
   [[c, b], [b, b], [b, c]]],

  [[[a, c], [a, c], [a, a]],
   [[b, c], [a, c], [a, b]],
   [[c, c], [a, c], [a, c]]],
end

def selector(a, b, c)
  [a, b, c].sample
end

def lselector(a, b)
  [a, b].sample
end
