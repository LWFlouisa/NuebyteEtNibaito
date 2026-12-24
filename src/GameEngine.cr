class LegacyDSL
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.enc(input), print input
  define_method self.enclg(input), puts input

  ## Negation Logic
  define_method self.ne(first_noun, second_noun), LegacyDSL.enc("Ne #{first_noun} ou #{second_noun}, ")
  define_method self.mais(third_noun), LegacyDSL.enclg("mais c'est #{third_noun}.")

  ## Contrastif
  define_method      self.cette(noun, color), LegacyDSL.enc("Cette #{noun} est #{color}. ")
  define_method   self.maisette(noun, color), LegacyDSL.enc("Maisette #{noun} est #{color}. ")
  define_method self.sinon(noun, c1, c2, c3), LegacyDSL.enclg("Sinon cette #{noun} n'est #{c1} ou #{c2}, mais c'est #{c3}.")

  ## Basic Grammar
  define_method self.osv(o, s, v), "(osv #{o} #{s} #{v})"
  define_method self.sov(s, o, v), "(sov #{s} #{o} #{v})"
  define_method self.vos(v, o, s), "(vos #{v} #{o} #{s})"

  ## Uncertain Use
  define_method self.vso(v, o, s), "(vso #{v} #{s} #{o})"

  ## Lists
  define_method self.liste(*indices), indices

  ## Specialized Types
  define_method self.pgramo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.ntupeo(o, s, v), "(obf #{o}, #{s}, #{v})"
  define_method self.pgrams(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.ntupes(s, o, v), "(suf #{s}, #{o}, #{v})"
  define_method self.pgramv(v, o, s), "(vof #{v}, #{o}, #{s})"
  define_method self.ntupev(v, o, s), "(vof #{v}, #{o}, #{s})"

  ## Matrice
  define_method self.matrice(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  
  ### Selectors
  define_method self.row(a, b, c), [a, b, c].sample
  define_method self.col(a, b, c), [a, b, c].sample
  define_method self.arr(a, b, c), [a, b, c].sample

  ## Liminal Selector
  define_method self.lim(a, b), [a, b].sample

  ## Basic Math
  define_method self.add(fn, sn), LegacyDSL.enclg(fn + sn)
  define_method self.sub(fn, sn), LegacyDSL.enclg(fn - sn)
  define_method self.div(fn, sn), LegacyDSL.enclg(fn / sn)
  define_method self.mul(fn, sn), LegacyDSL.enclg(fn * sn)
  define_method self.mod(fn, sn), LegacyDSL.enclg(fn % sn)

  ## Complex Math
  define_method self.expo(fn, sn), LegacyDSL.enclg(fn ** sn)
  define_method self.gcb(bit_size), LegacyDSL.enclg(bit_size)
  define_method self.gcc(bit_size, channel_count), LegacyDSL.enclg((bit_size ** 2) * channel_count)

  ### Convert probability to odds
  define_method self.cvo(probability, from_one), LegacyDSL.enclg(LegacyDSL.div(from_one, probability))

  ## Player Mechanics
  define_method self.plure(player, enemy_name), LegacyDSL.enclg("#{player} has lured #{enemy_name} in their direction.")
  define_method self.pstun(player, enemy_name), LegacyDSL.enclg("#{player} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(player, enemy_name, location), LegacyDSL.enclg("#{player} has trapped #{enemy_name} in #{location}.")

  ## Gribatomaton Mechanics
  define_method self.plure(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has lured #{enemy_name} in their direction.")
  define_method self.pstun(gribatoma, enemy_name), LegacyDSL.enclg("#{gribatoma} has stunned #{enemy_name} temporarily.")
  define_method self.ptrap(gribatoma, enemy_name, location), LegacyDSL.enclg("#{gribatoma} has trapped #{enemy_name} in #{location}.")

  ## Enemy Mechanics
  define_method self.plure(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has lured #{player} in their direction.")
  define_method self.pstun(enemy_name, player), LegacyDSL.enclg("#{enemy_name} has stunned #{player} temporarily.")
  define_method self.ptrap(enemy_name, player, location), LegacyDSL.enclg("#{enemy_name} has trapped #{player} in #{location}.")
end

class LunarCalender
  ## Loans Words
  # Cochon Au Homard - French version of Lobsterpig.
  # Robusuta Buta    - Japanese version of Lobsterpig.

  ## Standard Beasts
  # Standard enemies the mad scientist will face on her journeys.

  ### Sea Creatures
  # The spirits of pirates whom reincarnated as lobster like pig-men.

  # Cochonbuta         - [ Feminine ] La Cousinees De Le Aragnee Cochon, combines boars and lobsters.
  # Robusuta Au Homard - [ Masculine ] Le Cousines De Le Aragnee Cochon, landlocked version of Cochonbuta.

  ### Wearbears / Bear-Men
  # Standard form of the bear-man in mythology.

  # Ursinehomme        - [ Masculine ] Male version of wearbears.
  # ursinefemme        - [ Feminine ] Female version of wearbears.

  ### Kumabatto De Les Ghoules
  # Bear-bats are the vampiric version of standard wearbears, and considered undead. Can be appeased through offering them protection in their human form, and you can gain rewards for kindness.

  # Kumabatto   - The king of bear-bats.
  # Ursinepiros - The scientific name for bear-bats.

  ### Other Undead
  # The Quantumcrufied - Undead creatures whom were once men, that come back as victims of quantum crusafiction.

  ## Lunar Phases
  def self.new_moon(plev, elev)
    player_sanity = 10 * plev
    player_hp     = 10 * plev
    player_atk    =  2 * plev
    player_heal   =  2 * plev

    enemy_sanity =  2 * elev
    enemy_hp     =  2 * elev
    enemy_atk    = 10 * elev # player gets 5 damage when factoring in healing rate.

    lunar_phase = "Le phase lunaire es Nouvelle Luna."
    
    lunar_phase
  end

  def self.waxing_crescent(plev, elev)
    player_sanity = 9 * plev
    player_hp     = 9 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 4 * elev
    enemy_hp     = 4 * elev
    enemy_atk    = 8 * elev

    lunar_phase = "Le phase lunaire es Croissant A La Cire."
  
    lunar_phase
  end

  def self.first_quarter(plev, elev)
    player_sanity = 7 * plev
    player_hp     = 7 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 6 * elev
    enemy_hp     = 6 * elev
    enemy_atk    = 6 * elev

    lunar_phase = "Le phase lunaire es Premier Trimestre."

    lunar_phase
  end

  def self.waxing_gibbous(plev, elev)
    player_sanity = 6 * plev
    player_hp     = 6 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity  = 8 * elev
    enemy_hp      = 8 * elev
    enemy_atk     = 4 * elev

    lunar_phase = "Le phase lunaire es Cire De Gibbous."

    lunar_phase
  end

  def self.full_moon(plev, elev)
    player_sanity = 4 * plev
    player_hp     = 4 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 10 * elev
    enemy_hp     = 10 * elev
    enemy_atk    =  2 * elev

    lunar_phase = "Le phase lunaire es Pleine Lune."

    lunar_phase
  end

  def self.waning_gibbous(plev, elev)
    player_sanity = 6 * plev
    player_hp     = 6 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 8 * elev
    enemy_hp     = 8 * elev
    enemy_atk    = 4 * elev

    lunar_phase = "Le phase lunaire es Evetement Gibbous."

    lunar_phase
  end

  def self.last_quarter(plev, elev)
    player_sanity = 7 * plev
    player_hp     = 7 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 4 * elev
    enemy_hp     = 4 * elev
    enemy_atk    = 6 * elev

    lunar_phase = "Le phase lunaire es Dernier trimestre."

    lunar_phase
  end

  def self.waning_crescent(plev, elev)
    player_sanity = 8 * plev
    player_hp     = 8 * plev
    player_atk    = 2 * plev
    player_heal   = 2 * plev

    enemy_sanity = 2 * elev
    enemy_hp     = 2 * elev
    enemy_atk    = 8 * elev

    lunar_phase = "Le phase lunaire es Aurfeur."

    lunar_phase
  end

  def self.lunar_cycle(current_phase, player_level, enemy_level)
    lunar_phases = [0, 1, 2, 3, 4, 5, 6, 7]

    # The current lunar phase mod 7
    current_phase  = current_phase % 7

    if    current_phase == lunar_phases[0]
      BequestCalender::LunarSeason.new_moon(player_level, enemy_level)
    elsif current_phase == lunar_phases[1]
      BequestCalender::LunarSeason.waxing_crescent(player_level, enemy_level)
    elsif current_phase == lunar_phases[2]
      BequestCalender::LunarSeason.first_quarter(player_level, enemy_level)
    elsif current_phase == lunar_phases[3]
      BequestCalender::LunarSeason.waxing_gibbous(player_level, enemy_level)
    elsif current_phase == lunar_phases[4]
      BequestCalender::LunarSeason.full_moon(player_level, enemy_level)
    elsif current_phase == lunar_phases[5]
      BequestCalender::LunarSeason.waning_gibbous(player_level, enemy_level)
    elsif current_phase == lunar_phases[6]
      BequestCalender::LunarSeason.last_quarter(player_level, enemy_level)
    elsif current_phase == lunar_phases[7]
      BequestCalender::LunarSeason.waning_crescent(player_level, enemy_level)
    end

    sleep 2.seconds
  end
end

######################################################################################
#                                   Identity Management                              #
######################################################################################
class IdentityManagement
  def self.nom(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_name.txt", "w") { |f|
      f.print "sccran\n"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.print "senclg\n"
      f.print "sccran\n"
    }
  end

  def self.buttai(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_what.txt", "w") { |f|
      f.print "sccran\n"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.print "senclg\n"
      f.print "sccran\n"
    }
  end

  def self.temps(*phonemes)
    size_limit = phonemes.size
    index      = 0

    File.open("scripts/player/player_when.txt", "w") { |f|
      f.print "sccran\n"

      size_limit.times do
        current_phoneme = phonemes[index]

        f.puts current_phoneme
      end

      f.print "senclg\n"
      f.print "sccran\n"
    }
  end
end

###################################################################################################
#                                   Dynamic Enemy Stat Allocation                                 #
###################################################################################################
class MetricsOfAnalyticIncrementDiagnostics
  macro stat_display(name, content)
    def {{name}}
      {{content}}
    end
  end

  macro set_enemy_stats(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Assymetric battle counters
  stat_display self.lure_count(lures, character_name), puts "#{character_name} has #{lures} deceptive mimmicks to go."
  stat_display self.stun_count(stuns, character_name), puts "#{character_name} has #{stuns} stunning attempts to go."
  stat_display self.trap_count(traps, character_name), puts "#{character_name} has #{traps} trapping attempts to go."

  # Standard battle counters
  stat_display self.epee_count(epees, character_name), puts "#{character_name} has stabbbed #{epees} times."
  stat_display self.ishi_count(ishis, character_name), puts "#{character_name} has stabbbed #{ishis} times."
  stat_display self.bache_count(baches, character_name), puts "#{character_name} has stabbbed #{baches} times."

  # Dynamically adjusts enemy stats
  set_enemy_stats   enemy_hp(enemy_level, player_hp, percent_increment),  (player_hp * ( player_hp * percent_increment )) * enemy_level
  set_enemy_stats enemy_atk(enemy_level, player_atk, percent_increment), (player_atk * ( player_atk * percent_increment )) * enemy_level
  set_enemy_stats enemy_def(enemy_level, player_def, percent_increment), (player_def * ( player_def * percent_increment )) * enemy_level
end

class MatrixTypes
  macro dmatrice(name, content)
    def {{name}}
      {{content}}
    end
  end

  dmatrice self.level_three(a, b, c), [[[a, a, a], [a, a, b], [a, a, c]], [[b, b, a], [b, b, b], [b, b, c]], [[c, c, a], [c, c, b], [c, c, c]]]
  dmatrice self.level_three_negative(a, b, c), [[[[a, a], [a, a], [a, a]], [[a, a], [a, a], [a, b]], [[c, a], [b, a], [a, c]]], [[[b, b], [b, b], [b, a]], [[b, b], [b, b], [b, b]], [[c, b], [b, b], [a, c]]], [[[c, c], [c, c], [c, a]], [[c, c], [c, c], [c, b]], [[c, c], [b, c], [a, c]]]]

  dmatrice self.level_six(a, b, c, d, e, f), [[[[a, a, a, a, a, a], [a, a, a, a, a, e], [a, a, a, a, a, b], [a, a, a, a, a, d], [a, a, a, a, a, f], [a, a, a, a, a, c]], [[e, e, e, e, e, a], [e, e, e, e, e, e], [e, e, e, e, e, b], [e, e, e, e, e, d], [e, e, e, e, e, f], [e, e, e, e, e, c]], [[b, b, b, b, b, a], [b, b, b, b, b, e], [b, b, b, b, b, b], [b, b, b, b, b, d], [b, b, b, b, b, f], [b, b, b, b, b, c]], [[d, d, d, d, d, a], [d, d, d, d, d, e], [d, d, d, d, d, b], [d, d, d, d, d, d], [d, d, d, d, d, f], [d, d, d, d, d, c]], [[f, f, f, f, f, a], [f, f, f, f, f, e], [f, f, f, f, f, b], [f, f, f, f, f, d], [f, f, f, f, f, f], [f, f, f, f, f, c]], [[c, c, c, c, c, a], [c, c, c, c, c, e], [c, c, c, c, c, b], [c, c, c, c, c, d], [c, c, c, c, c, f], [c, c, c, c, c, c]]]]

  dmatrice self.level_eg(a1, a2, b1, b2, c1, c2, d1, d2, e1, e2, f1, f2), [[ [ a1, e1, b1, d1, f1, c1 ], [ e1, b1, d1, f1, c1, a1 ], [ b1, d1, f1, c1, a1, e1 ], [ d1, f1, c1, a1, e1, b1 ], [ f1, c1, a1, b1, d1, e1 ], [ c1, a1, e1, b1, d1, f1 ], ], [ [ a2, e2, b2, d2, f2, c2 ], [ e2, b2, d2, f2, c2, a2 ], [ b2, d2, f2, c2, a2, e2 ], [ d2, f2, c2, a2, e2, b2 ], [ f2, c2, a2, b2, d2, e2 ], [ c2, a2, e2, b2, d2, f2 ], ]]

  ## Specialized Models

  dmatrice self.nuitmarcheuse(n, i, g, h, t, w, a, l, k, e, r, b, c, d, f, j, m, o, p, q, s, u, v), [[[ n, i, g ], [ e, r, a ], [ j, k, m ], [ h, t, w ], [ b, c, d ], [ o, p, q ], [ a, l, k ], [ e, f, g ], [ s, u, v ]], [[ j, k, m ], [ n, i, g ], [ e, r, a ], [ o, p, q ], [ h, t, w ], [ b, c, d ], [ s, u, v ], [ a, l, k ], [ e, f, g ]], [[ e, r, a ], [ j, k, m ], [ n, i, g ], [ b, c, d ], [ o, p, q ], [ h, t, w ], [ e, f, g ], [ s, u, v ], [ a, l, k ]]]

  dmatrice self.marcheuse_de_jour(d, a, y, w, l, k, e, r, b, c, f, g, h, i, j, m, n, o, p, q, s, t, u, v, x), [[[d, a, y], [c, f, g], [p, q, s], [w, l, k], [h, i, j], [t, u, v], [e, r, b], [m, n, o], [w, x, y]], [[p, q, s], [d, a, y], [c, f, g], [t, u, v], [w, l, k], [h, i, j], [w, x, y], [e, r, b], [m, n, o]], [[c, f, g], [p, q, s], [d, a, y], [h, i, j], [t, u, v], [w, l, k], [m, n, o], [w, x, y], [e, r, b]]]

  dmatrice self.devesfukyana(d, e, v, s, f, u, k, y, a, n, b, c, g, h, i, j, m, o, p, q, t, w, x, z), [[[ d, e, v ], [ n, b, c ], [ o, pu, q ], [ s, f, u ], [ g, h, i ], [ t,  w, x ], [ k, y, a ], [ j, l, m ], [ z,  d, e ]], [[ o, pu, q ], [ d, e, v ], [ n, b, c ], [ t,  w, x ], [ s, f, u ], [ g, h, i ], [ z,  d, e ], [ k, y, a ], [ j, l, m ]], [ [ n, b, c ], [ o, pu, q ], [ d, e, v ], [ g, h, i ], [ t,  w, x ], [ s, f, u ], [ j, l, m ], [ z,  d, e ], [ k, y, a ]]]
end

module Nehangyaku
  class Daemonology
    def self.port_de_entre(value)
      value = value.to_i

      if value == 6660
        puts "Connecting to eternal torment..."

        system("ruby -run -ehttpd . -p #{value}")
      elsif value == 3330
        puts "Connecting to purgatory..."

        system("ruby -run -ehttpd . -p #{value}")
      else
        puts "Il y n'est un papier pour vous. Vous sont en Nehangyaku."
      end
    end
  end

  class Numerologique
    def self.ennemie_trois(en_name)
      puts "Il y est trois de #{en_name}."
    end

    def self.ennemie_six(en_name)
      puts "Il y est six de #{en_name}."
    end

    def self.ennemie_nueve(en_name)
      puts "Il y est nueve de #{en_name}."
    end
  end

  class Worship
    def self.worship_dakupreiste
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.dakupreiste_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.dakupreiste_punish
      end
    end

    def self.worship_mort_naussance
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.mort_naussance_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.mort_naussance_punish
      end
    end

    def self.bourreau_de_karma
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.bourreau_de_karma_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.bourreau_de_karma_punish 
      end
    end

    def self.horyo_de_noir
      god_favor = [
        [["favor",    "favor"], ["favor", "disfavor"]],
        [["disfavor", "favor"], ["disfavor", "favor"]],
      ]

      row_options = [0, 1]
      col_options = [0, 1]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_favor = god_favor[cur_row][cur_col][cur_arr]

      if    current_favor ==    "favor"; StealthDieties::DietyPower.horyo_de_noir_reward
      elsif current_favor == "disfavor"; StealthDieties::DietyPower.horyo_de_noir_punish
      end
    end
  end

  #################################################################################
  #                        Standard Rewards && Punishments                       #
  #################################################################################
  # Standard rewards && punishments that may evntually be replaced by a sanity   #
  # or trust detriment. While sometimes also having a random curse status effect. #
  #################################################################################
  class DietyPower

    # dakupreiste
    def self.dakupreiste_reward
    end

    def self.dakupreiste_punish
      puts "< The dark priest curses you && you turn into a vampire."
    end

    # mort naussance
    def self.mort_naussance_reward
    end

    def self.mort_naussance_punish
      puts "< The karada duplicata curses you to have every baby be stillborn."
    end

    # borreau de karma
    def self.bourreau_de_karma_reward
    end

    def self.bourreau_de_karma_punish
      puts "< The eexecutioner of karma chops your head off."

      puts "GAMEOVER"

      abort
    end

    # horyo_de_noir
    def self.horyo_de_noir_reward
    end

    def self.horyo_de_noir_punish
      puts "< The prisoner in black tries to stab you in the back."
    end

  end

  #################################################################################
  #                    Outside of standard worship sequences                      #
  #################################################################################
  # Sometimes in battles you might have a random status effect from a different   #
  # diety that gives you a distinct drawback that you have to manage.             #
  #################################################################################
  class DietyCurse
    def self.vampire_curse
      puts "The dark preist curses you into becoming a vampire."
    end

    def self.doll_curse
      puts "The haunted doll curses you into becoming a porcelain doll."
    end

    def self.living_purgatory
      puts "The executioner of karma does not give you the release of Saint Peter."
    end

    def self.bleeding_yen
      puts "You lost some yen. You lose yen every turn."
    end

    def self.curse_dice
      #            vampire  doll  purgatory  bleedingy
      # vampire    v,v      v,d   v,p        v,b
      # doll       d,v      d,d   d,p        d,b
      # purgatory  p,v      p,d   p,p        p,b
      # bleedingy  b,v      b,d   b,p        b,b

      curse_effects = [
        [["vampire",      "vampire"], ["vampire",     "doll"], ["vampire",      "purgatory"], ["vampire",      "bleeding yen"]],
        [["doll",         "vampire"], ["doll",        "doll"], ["doll",         "purgatory"], ["doll",         "bleeding yen"]],
        [["purgatory",    "vampire"], ["purgatory",   "doll"], ["purgatory",    "purgatory"], ["purgatory",    "bleeding yen"]],
        [["bleeding yen", "vampire"], ["bleedng yen", "doll"], ["bleeding yen", "purgatory"], ["bleeding yen", "bleeding yen"]],
      ]

      row_options = [0, 1, 2, 3]
      col_options = [0, 1, 2, 3]
      arr_options = [0, 1]

      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample

      current_curse = curse_effects[cur_row][cur_col][cur_arr]

      if    current_curse ==      "vampire"; StealthMutations::DietyCurses.vampire_curse
      elsif current_curse ==         "doll"; StealthMutations::DietyCurses.doll_curse
      elsif current_curse ==    "purgatory"; StealthMutations::DietyCurses.living_purgatory
      elsif current_curse == "bleeding yen"; StealthMutations::DietyCurses.bleeding_yen
      else
      end
    end
  end
end

class SelectorTypes
  macro selector_set(name, content)
    def {{name}}
      {{content}}
    end
  end

  # Basic Selectors
  selector_set self.row1(a, b, c), [a, b, c].sample
  selector_set self.col1(a, b, c), [a, b, c].sample
  selector_set self.arr1(a, b, c), [a, b, c].sample
  selector_set self.lim1(a, b),       [a, b].sample

  # Basic Two
  selector_set self.row2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col2(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.arr2(a, b, c, d, e, f), [a, b, c, d, e, f].sample

  # Edge Cases
  selector_set self.row3(a, b, c, d, e, f), [a, b, c, d, e, f].sample
  selector_set self.col3(a, b, c, d, e, f), [a, b, c, d, e, f].sample

  # Complex Algorithm
  selector_set trifid_row(a, b, c), [a, b, c].sample

  ## Primary Complexity
  selector_set trifid_col(a1, a2, a3, a4, a5, a6, a7, a8, a9), [a1, a2, a3, a4, a5, a6, a7, a8, a9].sample

  selector_set trifid_arr(a, b, c), [a, b, c].sample
end

# [[[ d,  e, v ], [ n,  b, c ], [ o, pu, q ], [ s, f, u ], [ g, h, i ], [ t, w, x ], [ k, y, a ], [ j, l, m ], [ z, d, e ]],
#  [[ o, pu, q ], [ d,  e, v ], [ n,  b, c ], [ t, w, x ], [ s, f, u ], [ g, h, i ], [ z, d, e ], [ k, y, a ], [ j, l, m ]],
#  [[ n,  b, c ], [ o, pu, q ], [ d,  e, v ], [ g, h, i ], [ t, w, x ], [ s, f, u ], [ j, l, m ], [ z, d, e ], [ k, y, a ]]]

class ReinforcementStructures
  def self.loss
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability * 0.95
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.gain
    current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
    current_information = File.read("data/statistics/label/current_information.txt")

    if current_probability > 0.999999999999999999
      current_probability = 0.9 / current_probability
    end
  
    case current_probability
    when -0.003921569000000000..0.287225000000000000
      "Im confident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.287225000000000001..0.522225000000000000
      "Im less unconfident it is not [ #{current_information} ] as its only #{current_probability}."
    when 0.522225000000000001..0.756112500000000000
      "Im almost sure it is [ #{current_information} ] because it has #{current_probability}."
    when 0.756112500000000001..0.999999999999999999
      "Im sure it is [ #{current_information} ] after all it has #{current_probability}."

    else
      "The probability is either to low or to large, so I cant determine exactly."
    end
  
    current_probability    = current_probability + 0.15
  
    File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
    File.write("data/statistics/label/current_information.txt",       current_information)
  end

  def self.dynamic_guillotine_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.loss
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.loss end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.loss end
    else
      ReinforcementStructures.loss
    end
  end

  def self.dynamic_reward_allocation
    l1_reasses = "level one reasses"
    l2_reasses = "level two reasses"
    l3_reasses = "level tre reasses"
    l4_reasses = "level fro reasses"

    reward_model = [
      [[l1_reasses, l1_reasses, l1_reasses, l1_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l2_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l3_reasses],
       [l1_reasses, l1_reasses, l1_reasses, l4_reasses]],
   
      [[l2_reasses, l2_reasses, l2_reasses, l1_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l2_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l3_reasses],
       [l2_reasses, l2_reasses, l2_reasses, l4_reasses]],
   
      [[l3_reasses, l3_reasses, l3_reasses, l1_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l2_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l3_reasses],
       [l3_reasses, l3_reasses, l3_reasses, l4_reasses]],
   
      [[l4_reasses, l4_reasses, l4_reasses, l1_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l2_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l3_reasses],
       [l4_reasses, l4_reasses, l4_reasses, l4_reasses]],
    ]

    row_options = [0, 1, 2, 3]
    col_options = [0, 1, 2, 3]
    arr_options = [0, 1, 2, 3]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_reward_structure = reward_model[cur_row][cur_col][cur_arr]

    if    current_reward_structure == l1_reasses;            ReinforcementStructures.gain
    elsif current_reward_structure == l2_reasses; 2.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l3_reasses; 3.times do ReinforcementStructures.gain end
    elsif current_reward_structure == l4_reasses; 4.times do ReinforcementStructures.gain end
    else
      ReinforcementStructures.gain
    end
  end

  def self.dynamic_mode_switcher
    modes = [
      [["deposit", "deposit"], ["deposit", "extract"]],
      [["extract", "deposit"], ["extract", "extract"]],
    ]
  
    row_options = [0, 1]
    col_options = [0, 1]
    arr_options = [0, 1]

    cur_row = row_options.sample
    cur_col = col_options.sample
    cur_arr = arr_options.sample

    current_mode = modes[cur_row][cur_col][cur_arr]

    if    current_mode == "deposit"; ReinforcementStructures.dynamic_reward_allocation
    elsif current_mode == "extract"; ReinforcementStructures.dynamic_guillotine_allocation
    else
      ReinforcementStructures.dynamic_guillotine_allocation
    end
  end
end


## Inferences are based on five followup questions.
class TreeStructure
  def self.inference(p, *args)
    q1, q2, q3, q4, q5 = args

    case p
    when -0.0003..0.1250; puts q1
    when  0.1260..0.3330; puts q2
    when  0.3331..0.5659; puts q3
    when  0.5660..0.7500; puts q4
    when  0.7501..0.9999; puts q5
    else
      " [ I'm not sure the right question to ask. ]"
    end
  end
end

###################################################################################################
#                                         Byte Predictor                                          #
###################################################################################################
# This drastically alters the machine learning implementation so that it can be used in the       #
# bytecode interpreter.                                                                           #
###################################################################################################
def bytepre(a1, a2, b1, b2, c1, c2)
  ## Labels
  labels = MatrixTypes.level_three_negative(a1, b1, c1)

  ## Descriptions
  descriptions = MatrixTypes.level_three_negative(a2, b2, c2)

  ## Probabilities
  probabilities = MatrixTypes.level_three_negative(0.125, 0.3625, 0.60)

  nrow = SelectorTypes.row1(-1, -2, -3)
  ncol = SelectorTypes.col1(-1, -2, -3)
  narr = SelectorTypes.arr1(-1, -2, -3)

  nlim = SelectorTypes.lim1(-1, -2)

  row = [0, 1, 2]
  col = [0, 1, 2]
  arr = [0, 1, 2]

  lim = [0, 1]

  active_row = row[nrow]
  active_col = col[ncol]
  active_arr = arr[narr]
  active_lim = lim[nlim]

  current_label        = labels[active_row][active_col][active_arr][active_lim]
  current_descriptions = descriptions[active_row][active_col][active_arr][active_lim]
  current_probability  = probabilities[active_row][active_col][active_arr][active_lim]

  converted_chances    = 1 / current_probability

  current_information  = "[#{current_label}, #{current_descriptions}]"

  print "#{current_information} #{current_probability}\n"

  converted_chances    = 1 / current_probability

  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)

  current_information = [current_label, current_descriptions, current_probability]


  if current_probability > 0.9
    current_probability = 1 - current_probability

    current_probability
  else
    current_probability
  end
end

#def nuitmarcheuse(*args)
#  n1, n1, i1, l2, g1, g2,
#  h1, h2, t1, t2, w1, w2,
#  a1, a2, l1, l2, k1, k2,
#  e1, e2, r1, r2, b1, b2,
#  c1, c2, d1, d2, f1, f2,
#  j1, j2, m1, m2, o1, o2,
#  p1, p2, q1, q2, s1, s2,
#  u1, u1,         v1, v2  = args
#
#  ## Symbols
#  symbols = MatrixTypes.nuitmarcheuse(n1, i1, g1, h1,
#                                      t1, w1, a1, l1,
#                                      k1, e1, r1, b1,
#                                      c1, d1, f1, j1,
#                                      m1, o1, p1, q1,
#                                          s1, u1, v1)
#
#  ## Descriptions
#  descriptions = MatrixTypes.nuitmarcheuse(n1, i1, g1, h1,
#                                           t1, w1, a1, l1,
#                                           k1, e1, r1, b1,
#                                           c1, d1, f1, j1,
#                                           m1, o1, p1, q1,
#                                               s1, u1, v1)
#
#  # Probabilities
#  probabilities = MatrixTypes.nuitmarcheuse(0.04, 0.04, 0.04, 0.04,
#                                            0.04, 0.04, 0.04, 0.04,
#                                            0.04, 0.04, 0.04, 0.04,
#                                            0.04, 0.04, 0.04, 0.04,
#                                            0.04, 0.04, 0.04, 0.04,
#                                            0.04, 0.04, 0.04, 0.04,
#                                                  0.04, 0.04, 0.04)
#
#  nrow = SelectorTypes.trifid_row(-1, -2, -3)
#  ncol = SelectorTypes.trifid_col(-1, -2, -3, -4, -5, -6, -7, -8, -9)
#  narr = SelectorTypes.trifid_arr(-1, -2, -3)
#
#  nlim = SelectorTypes.lim1(-1, -2)
#
#  row = [0, 1, 2]
#  col = [0, 1, 2, 3, 4, 5, 6, 7, 8]
#  arr = [0, 1, 2]
#
#  active_row = row[nrow]
#  active_col = col[ncol]
#  active_arr = arr[narr]
#
#  current_label        = labels[active_row][active_col][active_arr]
#  current_descriptions = descriptions[active_row][active_col][active_arr]
#  current_probability  = probabilities[active_row][active_col][active_arr]
#
#  converted_chances    = 1 / current_probability
#
#  current_information  = "[#{current_label}, #{current_descriptions}]"
#
#  print "#{current_information} #{current_probability}\n"
#
#  converted_chances    = 1 / current_probability
#
#  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
#  File.write("data/statistics/label/current_information.txt",       current_information)
#
#  current_information = [current_label, current_descriptions, converted_chances]
#
#  current_information
#end

#def daywalker(*args)
#  d1, d2, a1, a2, y1, y2,
#  w1, w2, l1, l2, k1, k2,
#  e1, e2, r1, r2, b1, b2,
#  c1, c2, f1, f2, g1, g2,
#  h1, h2, i1, i2, j1, j2,
#  m1, m2, n1, n2, o1, o2,
#  p1, p2, q1, q2, s1, s2,
#  t1, t2, u1, u2, v1, v2,
#                  x1, x2 = args
#
#  ## Symbols
#  symbols = MatrixTypes.marcheuse_de_jour(d1, a1, y1, w1,
#                                          l1, k1, e1, r1,
#                                          b1, c1, f1, g1,
#                                          h1, i1, j1, m1,
#                                          n1, o1, p1, q1,
#                                          s1, t1, u1, v1,
#                                                      x1)

#  ## Descriptions
#  descriptions = MatrixTypes.marcheuse_de_jour(d2, a2, y2, w2,
#                                               l2, k2, e2, r2,
#                                               b2, c2, f2, g2,
#                                               h2, i2, j2, m2,
#                                               n2, o2, p2, q2,
#                                               s2, t2, u2, v2,
#                                                           x2)

#  probabilities = MatrixTypes.marcheuse_de_jour(0.04, 0.04, 0.04, 0.04,
#                                                0.04, 0.04, 0.04, 0.04,
#                                                0.04, 0.04, 0.04, 0.04,
#                                                0.04, 0.04, 0.04, 0.04,
#                                                0.04, 0.04, 0.04, 0.04,
#                                                0.04, 0.04, 0.04, 0.04,
#                                                                  0.04)

#  nrow = SelectorTypes.trifid_row(-1, -2, -3)
#  ncol = SelectorTypes.trifid_col(-1, -2, -3, -4, -5, -6, -7, -8, -9)
#  narr = SelectorTypes.trifid_arr(-1, -2, -3)

#  nlim = SelectorTypes.lim1(-1, -2)

#  row = [0, 1, 2]
#  col = [0, 1, 2, 3, 4, 5, 6, 7, 8]
#  arr = [0, 1, 2]

#  active_row = row[nrow]
#  active_col = col[ncol]
#  active_arr = arr[narr]

#  current_label        = labels[active_row][active_col][active_arr]
#  current_descriptions = descriptions[active_row][active_col][active_arr]
#  current_probability  = probabilities[active_row][active_col][active_arr]

#  converted_chances    = 1 / current_probability

#  current_information  = "[#{current_label}, #{current_descriptions}]"

#  print "#{current_information} #{current_probability}\n"

#  converted_chances    = 1 / current_probability

#  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
#  File.write("data/statistics/label/current_information.txt",       current_information)

#  current_information = [current_label, current_descriptions, converted_chances]

#  current_information
#end
