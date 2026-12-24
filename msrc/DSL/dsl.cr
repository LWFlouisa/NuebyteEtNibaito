macro define_method(name, content)
  def {{name}}
    {{content}}
  end
end

define_method enc(input), print input
define_method enclg(input), puts input

## Negation Logic
define_method ne(first_noun, second_noun), enc("Ne #{first_noun} ou #{second_noun}, ")
define_method mais(third_noun), enclg("mais c'est #{third_noun}.")

## Contrastif
define_method      cette(noun, color), enc("Cette #{noun} est #{color}. ")
define_method   maisette(noun, color), enc("Maisette #{noun} est #{color}. ")
define_method sinon(noun, c1, c2, c3), enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

## Basic Grammar
define_method osv(o, s, v), "#{o} #{s} #{v}"
define_method sov(s, o, v), "#{s} #{o} #{v}"
define_method vos(v, o, s), "#{v} #{o} #{s}"

## Uncertain Use
define_method vso(v, o, s), "#{v} #{s} #{o}"

## Lists
define_method liste(*indices), indices

## Specialized Types
define_method pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
define_method ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
define_method pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
define_method ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
define_method pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
define_method ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

## Basic Math
define_method add(fn, sn), enclg(fn + sn)
define_method sub(fn, sn), enclg(fn - sn)
define_method div(fn, sn), enclg(fn / sn)
define_method mul(fn, sn), enclg(fn * sn)
define_method mod(fn, sn), enclg(fn % sn)

## Complex Math
define_method expo(fn, sn), enclg(fn ** sn)
define_method gcb(bit_size), enclg(bit_size)
define_method gcc(bit_size, channel_count), enclg((bit-size ** 2) * channel_count)

### Convert probability to odds
define_method cvo(probability, from_one), enclg(div(from_one, probability))
