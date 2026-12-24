module LegacyDSL
  ######################################################################################
  #                                    Legacy AI                                       #
  ######################################################################################
  class PlayerTracking
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end

  class EnemyTracking
    def self.find_candidate
      ## Determining user data and user choice.
      value = File.read("_input/user/user_choice.txt").to_s.to_i

      user_data   = File.readlines("_data/user/candidates.txt")
      user_choice = user_data[value]

      ## Processing AI focused data
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_initial_candidate = user_data[ai_choice]
      ai_search_limit      = user_data.size.to_i

      ## Create AI data from user data.
      ai_search_limit.times do
        if ai_choice == user_choice
          puts "The specific candidate was found. Terminating selection..."

          ai_data      = user_data.slice!(ai_choice)

          open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        else
          puts "The specific candidate is not found..."
        end
      end

      ## AI processing data.
      ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
      ai_data              = File.readlines("_data/ai/candidates.txt")
      ai_search_limit      = ai_data.size.to_i
      ai_next_candidate    = ai_data[ai_choice]

      ai_search_limit.times do
        if ai_next_candidate == user_choice
          ai_final_candidate = ai_next_candidate
    
          puts "Candidate found, processing input..."; sleep(1)

          File.open("_posts/input.md", "w") { |f|
            f.puts "## #{date_title}"
            f.puts "By process of elimination, the bot chose: #{ai_final_candidate}"
          }
        else
          puts "Candidate is not yet found..."

          ai_choice            = File.read("_data/ai/ai_choice.txt").to_s.to_i
          ai_data              = File.readlines("_data/ai/candidates.txt")
          ai_search_limit      = ai_data.size.to_i
          ai_next_candidate    = ai_data[ai_choice]

          ai_data      = user_data.slice!(ai_choice)

          File.open("_data/ai/candidates.txt", "w") { |f|
            f.puts ai_data
          }
        end
      end
    end

    def self.determine_damage(player_level, player_hp, base_gravity)
      # player_level = player_level.to_i
      # player_hp    = player_hp * player_level
      # base_gravity = base_gravity.to_f

      current_probability1 = 0.015
      current_probability2 = 0.015
      current_probability3 = 0.015

      gravitic1 = base_gravity * current_probability1 # -0.0000015 # current_probability1
      gravitic2 = base_gravity * current_probability2 # -0.0000015 # current_probability2
      gravitic3 = base_gravity * current_probability3 # -0.0000015 # current_probability3

      scaled_damage1 = 1.0 - gravitic1
      scaled_damage2 = 1.0 - gravitic2
      scaled_damage3 = 1.0 - gravitic3

      sum_of_each = ( scaled_damage1 + scaled_damage2 + scaled_damage3 ) / 3

      damage_rate = 10 - ( player_hp * ( 1.0 - sum_of_each ) )

      print "The players damage rate is: [ "
      print player_hp - damage_rate
      puts " ]"
    end
  end

  class Cerberus
    def self.convert_from_piano_to_percent(fake_percent)
      # if number is 0.eaaaaf, convert to real percent
      real_percent = fake_percent.tr ".cdefgab", ".0123456"
      real_percent = real_percent.to_f
  
      real_percent
    end

    ## Closer to the original intent, where each head represents unfalsifiable probability.
    def self.cerberus_piano(a, b, c, d)
      first_value  = convert_from_piano_to_percent(a) # a.tr ".cdefgab", ".0123456"  #.to_f
      second_value = convert_from_piano_to_percent(b) # b.tr ".cdefgab", ".0123456" #.to_f
      third_value  = convert_from_piano_to_percent(c) # c.tr ".cdefgab", ".0123456"  #.to_f
  
      first_value  = ( 1 / first_value ) ** d
      second_value = ( 1 / second_value ) ** d
      third_value  = ( 1 / third_value ) ** d

      "#{a}, #{b}, #{c} is processed in parallel."

      cerberus = [ first_value, second_value, third_value ]
    end

    ## This handles coverted probabilities.
    def self.cerberus(a, b, c, d)  
      first_value  = ( 1 / a ) ** d
      second_value = ( 1 / b ) ** d
      third_value  = ( 1 / c ) ** d

      "#{a}, #{b}, #{c} is processed in parallel."
    
      [ first_value, second_value, third_value ]
    end
  end

  ###############################################################################################################
  #                                              Basic Investigatif                                             #
  ###############################################################################################################
  class Investigatif
    def self.nom(a)
      "Mes nom est #{a}."
    end

    def self.ninom(a)
      "Mes nom est ne #{a}."
    end

    def self.buttai(b)
      "C'est un/une #{b}."
    end

    def self.nibuttai(b)
      "C'est non un/une #{b}."
    end

    def self.temps(c)
      "Le temp est #{c}."
    end

    def self.netemps(c)
      "Le temp est ne #{c}."
    end

    def self.fukin(d)
      "Je suis en le voisinage de #{d}."
    end

    def self.nifukin(d)
      "Je suis ne en le voisinage de #{d}."
    end

    def self.motif(e)
      "Mes raison pour ce est #{e}."
    end

    def self.nemotif(e)
      "Mes raison pour ce est ne #{e}."
    end

    def self.hono(f)
      "Mois methode pour le fabrication mes objectifs est #{f}."
    end

    def self.nihono(f)
      "Mois methode pour le fabrication mes objectifs est ne #{f}."
    end

    ## Unite specific people at a time and place
    def self.unir(a, b, c)
      "Je avoir unif a #{a} avec #{b} en the heure de #{c}."
    end

    def self.neunir(a, b, c)
      "Je ne avoir unif avec #{a} avec #{b} a #{c}."
    end

    ## Ego specific people what they think of and how to do it.
    def self.jiko(a, b, c)
      "Vous avoir damande moi #{a} a propos #{b} par #{c}."
    end

    def self.nijiko(a, b, c)
      "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
    end

    ## Archetype why a specific symbol happened.
    def self.genkei(a)
      "Je suis un etudiant a propos #{a}."
    end

    def self.nigenkei(a)
      "Je suis ne un etudiant a propos #{a}."
    end

    ## Derived from the term Sabot De Bois and Fensu in Japanese, indicates a lack of specific opinion about ancient artifacts.
    def self.sabofensu(a)
      "Moi ne avoir un avis de #{a}"
    end

    def self.nesabofensu(a)
      "Je pense de avoir le impact de #{a}"
    end

    # Rack of loosely tethered shoes represent moving knowledge to other domains.
    # The #{a} must be taken from #{b} and relocated at #{c} and saved for later.
    def self.saborakku(a)
      "Moi se deplacer un avis de #{a}"
    end

    # The impact of knowledge transferred to a different domain.
    def self.nesaborakku(a)
      "Moi se nedeplacer un avis de #{a}"
    end

    ## Museum compression
    def self.musee_comprime(a)
      "cette es musee comprime #{a}"
    end

    def self.ne_musee_comprime(a)
      "cette es ne musee comprime #{a}"
    end

    ## Instructing a doll to sit down.
    def self.poupee_sassoir(a)
      "Je avoir s'assoir en le chaise a #{a}."
    end

    ## Instructing a doll to not sit down.
    def self.ne_poupee_sassoir(a)
      "Je ne avoir s'assoir en le chaise a #{a}."
    end

    # That #{a} is warped into a black expanse.
    def self.noremodei(a)
      "Cette #{a} est noermodeios."
    end

    # That impression of #{a} that has warped into a black expanse.
    def self.ninoremodei(a)
      "Cette #{a} est anos ninoermodeios."
    end

    # to take abstract concepts and form them into a shape as if moved into a gravitic environment. 
    # forme de gravité
    def self.graviteformee(a, b)
      new_word = [a, b]

      "Le #{a} es uni avec #{b}: #{new_word[0]}#{new_word[1]}"
    end

    def self.negraviteformee(a, b)
      new_word = [a, b]

      "Le #{a} es ne uni avec #{b}: #{new_word[0]}#{new_word[1]}"
    end

    def self.incongruisho(a, b, c) # Turn off the television
      "The #{a} must be taken from #{b} and disposed of at #{c} and forgotten about."
    end

    # neincongruisho
    def self.neincongruisho(a, b, c) # Turn off the television
      "The impact of #{a} from the pattern of #{b} in the context of #{c}."
    end

    ###############################################################################################################
    #                                           Hybrid FUnctions                                                  #
    ###############################################################################################################
    # cette_incongruisho(cette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.cette_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    # maisette_incongruisho(maisette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.maisette_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    # sinon_incongruisho(maisette("pomme", "rouge"), "apple", "the table", "garbage can")
    def self.sinon_incongruisho(i, a, b, c)
      "#{i}: The #{a} has been found to have a pattern of #{b} in the context of #{c}."
    end

    def self.sabofensu_incongruisho(i, a, b, c)
      "I've forgotten about the impact: #{a} must be taken from #{b} and disposed of at #{c} and forgotten about."
    end

    def self.saborakku_incongruisho(i, a, b, c)
      "I must recheck: #{a} must be taken from #{b} and relocated to #{c} for research purposes."
    end

    def self.sabofensu_neincongruisho(i, a, b, c)
      "I must recheck the impact: I've forgotten #{a} must have been taken from #{b} and disposed of at #{c}."
    end

    def saborakku_neincongruisho(i, a, b, c)
      "I must recheck the impact: #{a} must be taken from #{b} and relocated to #{c} for research purposes."
    end

    ##########################################################################################
    #                                Layered Contradiction                                   #
    ##########################################################################################
    # This DSL is for handling contradictions and descrepancies in datasets, using between   #
    # that specified as A, and that specified as B, in order to evaluate what their          #
    # their difference is.                                                                   #
    ##########################################################################################
    def self.layer_contradiction(a, b)
      "#{a} is a contradiction of #{b}."
    end

    # Layer contradiction
    def self.couchemujun(a, b)
      "#{a} is a contradiction of #{b}."
    end

    # Mitigate contradiction
    def self.necouchemujun(a, b)
      "The impact or mitigation of contradiction #{a} and #{b} in the void."
    end

    # Layer descrepancy
    def self.couchesogo(a, b)
      "There is a descrepancy between #{a} and #{b}."
    end

    # Mitigate descrepancy
    def self.necouchesogo(a, b)
      "The impact or mitigation of the descrepancy between #{a} and #{b}."
    end

    ## Empty the layers of contradiction
    def self.couchemujunkyo(a, b) # [ Ku xa mun uh ki xoh ]
      "The layers between #{a} and #{b} are empty."
    end

    ## Emtpy the layers of descrepancy
    def self.couchesogokyo(a, b) # [ Ku xa svo goh ki xoh ]
      "The impact or mitigation the layers between #{a} and #{b} being empty."
    end
    
    ##########################################################################################################
    #                                       Daily And Nightly Activities                                     #
    ##########################################################################################################
    #          This documents daily and nightly activities with an agentic MC that the user instructs.       #
    ##########################################################################################################
    def self.park_car(a, b)
      "#{a} parks the car in #{b}."
    end

    def self.meet_friend(a, b)
      "#{a} meets a friend over at #{b}."
    end

    def self.discuss_history(a, b)
      "#{a} discusses personal history with #{b}."
    end

    def self.collaborate(a, b, c)
      "#{a} and #{b} collaborate on #{c}."
    end

    def self.extract_persona(a, b, c)
      "Extract #{a} from #{b}, as a is aware of c"
    end

    def self.contain_leakage(a, b)
      "#{a} contains leakage of #{b}."
    end

    def self.differentiate_holopersona(a, b)
      "#{a} differentiates holopersona #{b}"
    end

    def self.persona_select_item(a, b)
      "#{a} select item #{b}"
    end

    def self.soda_fountain(a, b)
      "#{a} located in #{b}"
    end

    def self.joker_the_babarbian(a, b)
      "#{a} is a #{b}"
    end

    def self.is_back_same_size(a, b)
      "#{a} is size of #{b} #{affirmation}"
    end

    def self.observe_wendigo_poodle(a, b, c)
      "#{a} and b observe the wendigo poodle. It destroys photographs of it when you take them. c is where it concentrates at a specific hour."
    end

    def self.connverted_porch(a, b)
      "#{a} and b having become an outside porch."
    end

    def self.dormatory(a, b)
      "#{a} is sleeping in dormatory #{b}"
    end

    def self.shared_restroom(a, b)
      "#{a} shares a restroom with guest #{b}"
    end

    def self.daily_activities(a, b, c, d, e, f, g, h, i, j)
      "#{a} #{b} #{c} #{d} #{e} #{f} #{g} #{h} #{i} #{j}"
    end

    def self.nightly_activities(a, b, c, d, e)
      "#{a} #{b} #{c} #{d} #{e}"
    end

    def self.false_invoice(a, b)
      "#{a} filed a false invoice to #{b}."
    end

    def self.false_information(a, b)
      "#{a} planted false information in #{b}."
    end

    def self.tug_at_raincoat(a, b)
      "#{a} tugged at the raincoat of #{b}."
    end

    # Derived from "gladius black", a mythological sword that absorbs all light.
    def self.gehadisoneros(a b)
      "#{a} est le gehadisonaros de #{b}."
    end

    # The space that which the black gladius once took up.
    def self.negehadisoneros(a, b)
      "Le espace de #{a} c'est comme un gehadisonaros de #{b}."
    end

    ## Sangui De Shiyuzumi -- Cinnabar red sumi ink laced with blood
    def self.svaneguxixumos(a, b)
      "#{a} is laced with the color of blood and #{b}."
    end

    def self.nesvaneguxixumos(a, b)
      "#{a} is laced with the color of blood and #{b}."
    end
  end
end

class Globals
  macro define_method(name, content)
    def {{name}}
      {{content}}
    end
  end

  define_method self.create_global(file_name, file_content), File.open(file_name, "w") { |f| f.puts file_content }
end

class Metadoc
  def self.doc_outfit(*args)
    meta_fname, fname, color,
    shape,      size = args

    File.open("scripts/#{meta_fname}.awa", "a") { |f|
      f.puts "#{fname} #{color} #{shape} #{size}"
    }
  end

  ## Metadocumentation
  #def self.doc_outfit2(file_name, file_contents), File.open("scripts/#{meta_fname}.awa", "a") { |f| f.puts file_contents }

  ## Document machine learning
  #define_method self.doc_cfs(file_name, file_output), File.open(file_name, "w") { |f| f.puts file_output }
end

class Filters
  # wane bhineb [ window pane shines brightly ]
  # bat larts [ black cat farts loudly ]
  # wlays qhess [ winona plays chess quietly ]
  # lookshelf parries [ large bookshelf carries pamphlets ]
  # boffee rug [ big coffee mug rests ]
  # brinks silk [ bianca drinks milk shakes ]
  # sright qarkens [ starlight bright darkens quickly ]
  # wat fuman [ werebears eat human flesh ]

  def self.floating_finger(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    puts "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.floating_finger_null(a, b)
    right = [":right_finger", a.split(" ")]
    left  = [":left_finger",  b.split(" ")]

    floating = [":floating_finger", right[1][1], left[1][0]]

    "#{floating[0]} #{floating[1]}_#{floating[2]}"
  end

  def self.spooney(first_word, second_word)
    first_replacement = first_word.split("")
    second_replacement = second_word.split("")

    spooned_first = first_word.tr first_replacement[0], second_replacement[0]
    spooned_second = second_word.tr second_replacement[0], first_replacement[0]

    "#{spooned_first} #{spooned_second}"
  end

  def self.transpile(file_name, file_contents)
    new_file = <<-TRANSPILE
    #{file_contents}
    TRANSPILE

    File.open(file_contents, "w") { |f|
      f.puts new_file
    }
  end

  # The collission between floating fingers and spoonerisms.
  def self.ocasbesce(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocasbesce_null(a, b, c, d) # ocaoh_sbeliskr
    if a.nil?
      puts "Erreur: Il y es ne ocasbesce de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocasbesce de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocasbesce de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocasbesce de [D]."
    end

    Filters.floating_finger_null(spooney(a, b), spooney(c, d))
  end

  def self.cana_sunos(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne cana_sunos de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne cana_sunos de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne cana_sunos de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne cana_sunos de [D]."
    end

    floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.ocatfasba(a, b, c, d)
    if a.nil?
      puts "Erreur: Il y es ne ocatfasba de [A]."
    end

    if b.nil?
      puts "Erreur: Il y es ne ocatfasba de [B]."
    end

    if c.nil?
      puts "Erreur: Il y es ne ocatfasba de [C]."
    end

    if d.nil?
      puts "Erreur: Il y es ne ocatfasba de [D]."
    end

    Filters.floating_finger(spooney(a, b), spooney(c, d))
  end

  def self.predict_spoons(*args)
    a, b, c, d,
    e, f, g, h,
    i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    bytepre(:hallucination_one,  first_finger,
            :hallucination_two, second_finger,
            :hallucination_tre,  third_finger)
  end

  def self.transpile_spoons(*args)
    search_space, file_name, a, b, c, d,
                             e, f, g, h,
                             i, j, k, l = args

    first_finger  = floating_finger(spooney(a, b), spooney(c, d))
    second_finger = floating_finger(spooney(e, f), spooney(g, h))
    third_finger  = floating_finger(spooney(i, j), spooney(k, l))

    Filters.transpile(file_name, "hlim #{search_space} #{first_finger} #{second_finger} #{third_finger}")
  end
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
  dmatrice self.nuitmarcheuse(n, i, g, h, t, w, a, l, k, e, r, b, c, d, f, j, m, o, p, q, s, u, v), [[[n, i, g], [e, r, a], [j, k, m], [h, t, w], [b, c, d], [o, p, q], [a, l, k], [e, f, g], [s, u, v]], [[j, k, m], [n, i, g], [e, r, a], [o, p, q], [h, t, w], [b, c, d], [s, u, v], [a, l, k], [e, f, g]], [[e, r, a], [j, k, m], [n, i, g], [b, c, d], [o, p, q], [h, t, w], [e, f, g], [s, u, v], [a, l, k]]]

  dmatrice self.marcheuse_de_jour(d, a, y, w, l, k, e, r, b, c, f, g, h, i, j, m, n, o, p, q, s, t, u, v, x), [[[d, a, y], [c, f, g], [p, q, s], [w, l, k], [h, i, j], [t, u, v], [e, r, b], [m, n, o], [w, x, y]], [[p, q, s], [d, a, y], [c, f, g], [t, u, v], [w, l, k], [h, i, j], [w, x, y], [e, r, b], [m, n, o]], [[c, f, g], [p, q, s], [d, a, y], [h, i, j], [t, u, v], [w, l, k], [m, n, o], [w, x, y], [e, r, b]]]

  dmatrice self.devesfukyana(d, e, v, s, f, u, k, y, a, n, b, c, g, h, i, j, m, o, p, q, t, w, x, z), [[[ d, e, v ], [ n, b, c ], [ o, pu, q ], [ s, f, u ], [ g, h, i ], [ t,  w, x ], [ k, y, a ], [ j, l, m ], [ z,  d, e ]], [[ o, pu, q ], [ d, e, v ], [ n, b, c ], [ t,  w, x ], [ s, f, u ], [ g, h, i ], [ z,  d, e ], [ k, y, a ], [ j, l, m ]], [ [ n, b, c ], [ o, pu, q ], [ d, e, v ], [ g, h, i ], [ t,  w, x ], [ s, f, u ], [ j, l, m ], [ z,  d, e ], [ k, y, a ]]]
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
end

## Inferences are based on five followup questions.
class TreeStructure
  def self.inference(p, *kwargs)
    q = kwargs[0]

    case p
    when -0.0003..0.1250; puts q[0]
    when  0.1260..0.3330; puts q[1]
    when  0.3331..0.5659; puts q[2]
    when  0.5660..0.7500; puts q[3]
    when  0.7501..0.9999; puts q[4]
    else
      " [ I'm not sure the right question to ask. ]"
    end
  end
end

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

###################################################################################################
#                                  Floor Plan Prediction Algorithm                                #
###################################################################################################
# This is a floor plan prediction algorithm that allows you to predict what tile combination are  #
# likely to happen when all possible tiles are in superposition of each other. Which can also be  #
# used in tandem with Ocabesce to imagine new tile combination that get predicted by the baysian  #
# algorithm                                                                                       #
#                                                                                                 #
# The future plan is to have probabilities from this used to create more informed followup        #
# questions and base player stat progression and regressions on the current floor plan of specifc #
# vault layout.                                                                                   #
###################################################################################################
class FloorPlanPredictions
  def self.floor_plan_prediction(*args)
    a1, a2, a3, b1, b2, b3, c1, c2, c3 = args

    a = [a1, a2, a3]
    b = [b1, b2, b3]
    c = [c1, c2, c3]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_one = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_two = MatrixTypes.level_three_negative( 0.125, 0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    base_tre = MatrixTypes.level_three_negative(0.125,  0.3125, 0.999)[cur_row][cur_col][cur_arr][cur_lim]

    matrix = [MatrixTypes.level_three_negative(a[0], b[0], c[0]),
              MatrixTypes.level_three_negative(a[1], b[1], c[1]),
              MatrixTypes.level_three_negative(a[2], b[2], c[2])]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_y = matrix[0][cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_x = matrix[1][cur_row][cur_col][cur_arr][cur_lim]

    cur_row = SelectorTypes.row1(0, 1, 2)
    cur_col = SelectorTypes.col1(0, 1, 2)
    cur_arr = SelectorTypes.arr1(0, 1, 2)
    cur_lim = SelectorTypes.lim1(0, 1)

    current_z = matrix[2][cur_row][cur_col][cur_arr][cur_lim]

    ## Current Information
    current_information = "[#{current_y}][#{current_x}][#{current_z}]"

    current_probability = base_one * base_two * base_tre

    # Predict counterfactual symbol
    File.write("data/statistics/symbol/current_label.txt",                 current_symbol)

    # Predict counterfactual score
    File.write("data/statistics/probability/current_probability.txt", current_probability)

    # Assign information as counterfactual label
    File.write("data/statistics/label/current_information.txt",            current_information)

    # Create counterfactual description
    File.write("data/statistics/description/current_description.txt",      current_description)

    puts [current_symbol, current_description, current_probability]

    [current_x, current_y, current_z]
  end
end

class ComplexSimulations
  def self.night_walker(*args)
    n1, n2, i1, i2, g1, g2,
    h1, h2, t1, t2, w1, w2,
    a1, a2, l1, l2, k1, k2,
    e1, e2, r1, r2, b1, b2,
    c1, c2, d1, d2, f1, f2,
    j1, j2, m1, m2, o1, o2,
    p1, p2, q1, q2, s1, s2,
    u1, u2,         v1, v2 = args

    ## Mapping To Arrays
    n = [n1, n2, 0.00008218955290540]; i = [t1, t2, 0.00008218955290540];
    g = [g1, g2, 0.00008218955290540]; h = [h1, h2, 0.00008218955290540];
    t = [t1, t2, 0.00008218955290540]; w = [w1, w2, 0.00008218955290540];
    a = [a1, a2, 0.00008218955290540]; l = [l1, l2, 0.00008218955290540];
    k = [k1, k2, 0.00008218955290540]; e = [e1, e2, 0.00008218955290540];
    r = [r1, r2, 0.00008218955290540]; b = [b1, b2, 0.00008218955290540];
    c = [c1, c2, 0.00008218955290540]; d = [d1, d2, 0.00008218955290540];
    f = [f1, f2, 0.00008218955290540]; j = [j1, j2, 0.00008218955290540];
    m = [m1, m2, 0.00008218955290540]; o = [o1, o2, 0.00008218955290540];
    p = [p1, p2, 0.00008218955290540]; q = [q1, q2, 0.00008218955290540];
    s = [s1, s2, 0.00008218955290540]; u = [u1, u2, 0.00008218955290540];
    v = [v1, v2, 0.00008218955290540];

    symbols     = MatrixTypes.nuitmarcheuse(n[0], i[0], g[0], h[0], t[0],
                                            w[0], a[0], l[0], k[0], e[0],
                                            r[0], b[0], c[0], d[0], f[0],
                                            j[0], m[0], o[0], p[0], q[0],
                                            s[0],       u[0],       v[0])

    description = MatrixTypes.nuitmarcheuse(n[1], i[1], g[1], h[1], t[1],
                                            w[1], a[1], l[1], k[1], e[1],
                                            r[1], b[1], c[1], d[1], f[1],
                                            j[1], m[1], o[1], p[1], q[1],
                                            s[1],       u[1],       v[1])

    confidence_scores = MatrixTypes.nuitmarcheuse(n[2], i[2], g[2], h[2], t[2],
                                                  w[2], a[2], l[2], k[2], e[2],
                                                  r[2], b[2], c[2], d[2], f[2],
                                                  j[2], m[2], o[2], p[2], q[2],
                                                  s[2],       u[2],       v[2])

    balancer     = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

    nrow = selector(-1, -2, -3)
    ncol = selector(-1, -2, -3)
    narr = selector(-1, -2, -3)

    nlim = lselector(-1, -2)

    row = [0, 1, 2]
    col = [0, 1, 2]
    arr = [0, 1, 2]

    lim = [0, 1]

    active_row = row[nrow]
    active_col = col[ncol]
    active_arr = arr[narr]
    active_lim = lim[nlim]

    current_symbol      = symbols[active_row][active_col][active_lim]
    current_description = description[active_row][active_col][active_lim]
    current_probability = confidence_scores[active_row][active_col][active_lim] * balancer
  end

  def self.parallel_vaults()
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
  stat_display self.lure_count(lures, character_name), puts "#{character_name} has deceptively mimmicked #{lures} times."
  stat_display self.stun_count(stuns, character_name), puts "#{character_name} has stunned #{stuns} times."
  stat_display self.trap_count(traps, character_name), puts "#{character_name} has trapped #{lures} times."

  # Standard battle counters
  stat_display self.epee_count(epees, character_name), puts "#{character_name} has stabbbed #{epees} times."
  stat_display self.ishi_count(ishis, character_name), puts "#{character_name} has stabbbed #{ishis} times."
  stat_display self.bache_count(baches, character_name), puts "#{character_name} has stabbbed #{baches} times."

  # Dynamically adjusts enemy stats
  set_enemy_stats   enemy_hp(enemy_level, player_hp, percent_increment),  (player_hp * ( player_hp * percent_increment )) * enemy_level
  set_enemy_stats enemy_atk(enemy_level, player_atk, percent_increment), (player_atk * ( player_atk * percent_increment )) * enemy_level
  set_enemy_stats enemy_def(enemy_level, player_def, percent_increment), (player_def * ( player_def * percent_increment )) * enemy_level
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

module Obelisk
  class Language
    def self.generate_phrase
      word_classes = [[
        [
          [["Le",  "Le"], ["Le",  "La"], ["Le",  "Les"]],
          [["La",  "Le"], ["La",  "La"], ["La",  "Les"]],
          [["Les", "Le"], ["Les", "La"], ["Les", "Les"]],
        ], [
          [["Anu",  "Anu"], ["Anu",  "Ana"], ["Anu",  "Anos"]],
          [["Ana",  "Anu"], ["Ana",  "Ana"], ["Ana",  "Anos"]],
          [["Anos", "Anu"], ["Anos", "Ana"], ["Anos", "Anus"]],
        ], [
          [["Lanu",  "Lanu"], ["Lanu",  "Lana"], ["Lanu",  "Lanos"]],
          [["Lana",  "Lanu"], ["Lana",  "Lana"], ["Lana",  "Lanos"]],
          [["Lanos", "Lanu"], ["Lanos", "Lana"], ["Lanos", "Lanos"]],
        ],
      ], [
        [
          [["El",  "El"], ["El",  "Al"], ["El",  "Els"]],
          [["Al",  "El"], ["Al",  "Al"], ["Al",  "Els"]],
          [["Els", "El"], ["Els", "Al"], ["Els", "Els"]],
        ], [
          [["Nua",  "Naa"], ["Nua",  "Naa"], ["Nua",  "Nosa"]],
          [["Naa",  "Naa"], ["Naa",  "Naa"], ["Naa",  "Nosa"]],
          [["Nosa", "Naa"], ["Nosa", "Naa"], ["Nosa", "Nosa"]],
        ], [
          [["Nula",  "Nula"], ["Nula",  "Nala"], ["Nula",  "Nosal"]],
          [["Nala",  "Nula"], ["Nala",  "Nala"], ["Nala",  "Nosal"]],
          [["Nosal", "Nula"], ["Nosal", "Nala"], ["Nosal", "Nosal"]],
        ],
      ]]

      context_window = [0, 1, 2]
      row_options    = [0, 1, 2]
      col_options    = [0, 1, 2]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("data/npc/dialogue/sanity.txt").to_i

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_word_class = word_classes[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      ## This covers the generation of classified nouns.
      ho   = ["homme",        "ommehay"]
      fe   = ["femme",        "emmefay"]
      fi   = ["fille",        "illefay"]
      ga   = ["garcon",       "arcongay"]
      ta   = ["tante",        "antetay"]
      oj   = ["oncle",        "cleoney"]
      cofi = ["cousinfille",  "ousincay illefay"]
      coga = ["cousingarcon", "ousincay arcongay"]
      grm  = [ "grandmere",   "randgay eremay"]
      grp  = [ "grandpere",   "randgay erepay"]

      ct   = [    "chat",      "atchay"]
      ch   = [   "chien",     "ienchay"]
      oi   = [  "oiseau",    "seauoiay"]
      gr   = [  "souris",     "ourisay"]
      ou   = [    "ours",      "ursoay"]
      wo   = [ "orgueil",   "gueiloray"]
      pr   = ["ostritch", "ritchostray"]
      po   = [  "jiraff",    "iraffjay"]
      pi   = ["écureuil",  "ureuilecay"]

      m    = ["maison", "aisonmay"]
      c    = [ "cabin",  "abincay"]
      e    = [ "ecole",   "coleay"]

      oju  = [   "ojijaku",    "jijakuoay"]
      neo  = ["ne ojijaku", "ne jijakuoay"]

      nouns_sanity = [[
        [[ho[0],   ho[0]], [ho[0],   fe[0]], [ho[0],   fi[0]], [ho[0],   ga[0]], [ho[0],   ta[0]], [ho[0],   oj[0]], [ho[0],   cofi[0]], [ho[0],   coga[0]], [ho[0],   grm[0]], [ho[0],   grp[0]]],
        [[fe[0],   ho[0]], [fe[0],   fe[0]], [fe[0],   fi[0]], [fe[0],   ga[0]], [fe[0],   ta[0]], [fe[0],   oj[0]], [fe[0],   cofi[0]], [fe[0],   coga[0]], [fe[0],   grm[0]], [fe[0],   grp[0]]],
        [[fi[0],   ho[0]], [fi[0],   fe[0]], [fi[0],   fi[0]], [fi[0],   ga[0]], [fi[0],   ta[0]], [fi[0],   oj[0]], [fi[0],   cofi[0]], [fi[0],   coga[0]], [fi[0],   grm[0]], [fi[0],   grp[0]]],
        [[ga[0],   ho[0]], [ga[0],   fe[0]], [ga[0],   fi[0]], [ga[0],   ga[0]], [ga[0],   ta[0]], [ga[0],   oj[0]], [ga[0],   cofi[0]], [ga[0],   coga[0]], [ga[0],   grm[0]], [ga[0],   grp[0]]],
        [[ta[0],   ho[0]], [ta[0],   fe[0]], [ta[0],   fi[0]], [ta[0],   ga[0]], [ta[0],   ta[0]], [ta[0],   oj[0]], [ta[0],   cofi[0]], [ta[0],   coga[0]], [ta[0],   grm[0]], [ta[0],   grp[0]]],
        [[oj[0],   ho[0]], [oj[0],   fe[0]], [oj[0],   fi[0]], [oj[0],   ga[0]], [oj[0],   ta[0]], [oj[0],   oj[0]], [oj[0],   cofi[0]], [oj[0],   coga[0]], [oj[0],   grm[0]], [oj[0],   grp[0]]],
        [[cofi[0], ho[0]], [cofi[0], fe[0]], [cofi[0], fi[0]], [cofi[0], ga[0]], [cofi[0], ta[0]], [cofi[0], oj[0]], [cofi[0], cofi[0]], [cofi[0], coga[0]], [cofi[0], grm[0]], [cofi[0], grp[0]]],
        [[coga[0], ho[0]], [coga[0], fe[0]], [coga[0], fi[0]], [coga[0], ga[0]], [coga[0], ta[0]], [coga[0], oj[0]], [coga[0], cofi[0]], [coga[0], coga[0]], [coga[0], grm[0]], [coga[0], grp[0]]],
        [[grm[0],  ho[0]], [grm[0],  fe[0]], [grm[0],  fi[0]], [grm[0],  ga[0]], [grm[0],  ta[0]], [grm[0],  oj[0]], [grm[0],  cofi[0]], [grm[0],  coga[0]], [grm[0],  grm[0]], [grm[0],  grp[0]]],
        [[grp[0],  ho[0]], [grp[0],  fe[0]], [grp[0],  fi[0]], [grp[0],  ga[0]], [grp[0],  ta[0]], [grp[0],  oj[0]], [grp[0],  cofi[0]], [grp[0],  coga[0]], [grp[0],  grm[0]], [grp[0],  grp[0]]],
      ], [
        [[ct[0], ct[0]], [ct[0], ch[0]], [ct[0], oi[0]], [ct[0], gr[0]], [ct[0], wo[0]], [ct[0], ou[0]], [ct[0], pr[0]], [ct[0], po[0]]],
        [[ch[0], ct[0]], [ch[0], ch[0]], [ch[0], oi[0]], [ch[0], gr[0]], [ch[0], wo[0]], [ch[0], ou[0]], [ch[0], pr[0]], [ch[0], po[0]]],
        [[oi[0], ct[0]], [oi[0], ch[0]], [oi[0], oi[0]], [pi[0], gr[0]], [oi[0], wo[0]], [oi[0], ou[0]], [oi[0], pr[0]], [oi[0], po[0]]],
        [[gr[0], ct[0]], [gr[0], ch[0]], [gr[0], oi[0]], [gr[0], gr[0]], [gr[0], wo[0]], [gr[0], ou[0]], [gr[0], pr[0]], [gr[0], po[0]]],
      ], [
        [[m[0], m[0]], [m[0], c[0]], [m[0], e[0]]],
        [[c[0], m[0]], [c[0], c[0]], [c[0], e[0]]],
        [[e[0], m[0]], [e[0], c[0]], [e[0], e[0]]],
      ], [
        [[oju[0], oju[0]], [oju[0], neo[0]]],
        [[neo[0], oju[0]], [neo[0], neo[0]]],
      ]]

      nouns_insanity = [[
        [[ho[1],   ho[1]], [ho[1],   fe[1]], [ho[1],   fi[1]], [ho[1],   ga[1]], [ho[1],   ta[1]], [ho[1],   oj[1]], [ho[1],   cofi[1]], [ho[1],   coga[1]], [ho[1],   grm[1]], [ho[1],   grp[1]]],
        [[fe[1],   ho[1]], [fe[1],   fe[1]], [fe[1],   fi[1]], [fe[1],   ga[1]], [fe[1],   ta[1]], [fe[1],   oj[1]], [fe[1],   cofi[1]], [fe[1],   coga[1]], [fe[1],   grm[1]], [fe[1],   grp[1]]],
        [[fi[1],   ho[1]], [fi[1],   fe[1]], [fi[1],   fi[1]], [fi[1],   ga[1]], [fi[1],   ta[1]], [fi[1],   oj[1]], [fi[1],   cofi[1]], [fi[1],   coga[1]], [fi[1],   grm[1]], [fi[1],   grp[1]]],
        [[ga[1],   ho[1]], [ga[1],   fe[1]], [ga[1],   fi[1]], [ga[1],   ga[1]], [ga[1],   ta[1]], [ga[1],   oj[1]], [ga[1],   cofi[1]], [ga[1],   coga[1]], [ga[1],   grm[1]], [ga[1],   grp[1]]],
        [[ta[1],   ho[1]], [ta[1],   fe[1]], [ta[1],   fi[1]], [ta[1],   ga[1]], [ta[1],   ta[1]], [ta[1],   oj[1]], [ta[1],   cofi[1]], [ta[1],   coga[1]], [ta[1],   grm[1]], [ta[1],   grp[1]]],
        [[oj[1],   ho[1]], [oj[1],   fe[1]], [oj[1],   fi[1]], [oj[1],   ga[1]], [oj[1],   ta[1]], [oj[1],   oj[1]], [oj[1],   cofi[1]], [oj[1],   coga[1]], [oj[1],   grm[1]], [oj[1],   grp[1]]],
        [[cofi[1], ho[1]], [cofi[1], fe[1]], [cofi[1], fi[1]], [cofi[1], ga[1]], [cofi[1], ta[1]], [cofi[1], oj[1]], [cofi[1], cofi[1]], [cofi[1], coga[1]], [cofi[1], grm[1]], [cofi[1], grp[1]]],
        [[coga[1], ho[1]], [coga[1], fe[1]], [coga[1], fi[1]], [coga[1], ga[1]], [coga[1], ta[1]], [coga[1], oj[1]], [coga[1], cofi[1]], [coga[1], coga[1]], [coga[1], grm[1]], [coga[1], grp[1]]],
        [[grm[1],  ho[1]], [grm[1],  fe[1]], [grm[1],  fi[1]], [grm[1],  ga[1]], [grm[1],  ta[1]], [grm[1],  oj[1]], [grm[1],  cofi[1]], [grm[1],  coga[1]], [grm[1],  grm[1]], [grm[1],  grp[1]]],
        [[grp[1],  ho[1]], [grp[1],  fe[1]], [grp[1],  fi[1]], [grp[1],  ga[1]], [grp[1],  ta[1]], [grp[1],  oj[1]], [grp[1],  cofi[1]], [grp[1],  coga[1]], [grp[1],  grm[1]], [grp[1],  grp[1]]],
      ], [
        [[ct[1], ct[1]], [ct[1], ch[1]], [ct[1], oi[1]], [ct[1], gr[1]], [ct[1], wo[1]], [ct[1], ou[1]], [ct[1], pr[1]], [ct[1], po[1]]],
        [[ch[1], ct[1]], [ch[1], ch[1]], [ch[1], oi[1]], [ch[1], gr[1]], [ch[1], wo[1]], [ch[1], ou[1]], [ch[1], pr[1]], [ch[1], po[1]]],
        [[oi[1], ct[1]], [oi[1], ch[1]], [oi[1], oi[1]], [pi[1], gr[1]], [oi[1], wo[1]], [oi[1], ou[1]], [oi[1], pr[1]], [oi[1], po[1]]],
        [[gr[1], ct[1]], [gr[1], ch[1]], [gr[1], oi[1]], [gr[1], gr[1]], [gr[1], wo[1]], [gr[1], ou[1]], [gr[1], pr[1]], [gr[1], po[1]]],
      ], [
        [[m[1], m[1]], [m[1], c[1]], [m[1], e[1]]],
        [[c[1], m[1]], [c[1], c[1]], [c[1], e[1]]],
        [[e[1], m[1]], [e[1], c[1]], [e[1], e[1]]],
      ], [
        [[oju[1], oju[1]], [oju[1], neo[1]]],
        [[neo[1], oju[1]], [neo[1], neo[1]]],
      ]]

      nouns       = [nouns_sanity, nouns_insanity]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      cur_con    = context_window.sample

      if    cur_con == 0
        row_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        col_options    = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]  
      elsif cur_con == 1
        row_options    = [0, 1, 2, 3]
        col_options    = [0, 1, 2, 3]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 2
        row_options    = [0, 1, 2]
        col_options    = [0, 1, 2]
        arr_options    = [0, 1]

        # Modifies word genders based on sanity state.
        #cur_san = 0

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      elsif cur_con == 3
        row_options    = [0, 1]
        col_options    = [0, 1]
        arr_options    = [0, 1]

        #cur_con = context_window.sample
        cur_row =    row_options.sample
        cur_col =    col_options.sample
        cur_arr =    arr_options.sample

        chosen_noun = nouns[current_sanity][cur_con][cur_row][cur_col][cur_arr]
      end

      ## This covers the adjectives that follows the nouns.
      t  = ["tsin",            "sintway"] # Possibly an ox
      p  = ["petite",         "etitepay"]
      s1 = ["sucré",           "ucrepay"]
      r  = ["roudy",           "oudyray"]
      l  = ["l'éducation", "ducationley"]
      s2 = ["sages",            "agesay"]

      adjectives_sanity = [[
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
      ], [
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
      ], [
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
      ], [
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
      ], [
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
      ], [
        [[s2[0], t[0]], [s2[0], p[0]], [s2[0], s1[0]], [s2[0], r[0]], [s2[0], l[0]], [s2[0], s2[0]]],
        [[t[0],  t[0]], [t[0],  p[0]], [t[0],  s1[0]], [t[0],  r[0]], [t[0],  l[0]], [t[0],  s2[0]]],
        [[p[0],  t[0]], [p[0],  p[0]], [p[0],  s1[0]], [p[0],  r[0]], [p[0],  l[0]], [p[0],  s2[0]]],
        [[s1[0], t[0]], [s1[0], p[0]], [s1[0], s1[0]], [s1[0], r[0]], [s1[0], l[0]], [s1[0], s2[0]]],
        [[r[0],  t[0]], [r[0],  p[0]], [r[0],  s1[0]], [r[0],  r[0]], [r[0],  l[0]], [r[0],  s2[0]]],
        [[l[0],  t[0]], [l[0],  p[0]], [l[0],  s1[0]], [l[0],  r[0]], [l[0],  l[0]], [l[0],  s2[0]]],
      ]]

      adjectives_insanity = [[
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
      ], [
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
      ], [
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
      ], [
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
      ], [
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
      ], [
        [[s2[1], t[1]], [s2[1], p[1]], [s2[1], s1[1]], [s2[1], r[1]], [s2[1], l[1]], [s2[1], s2[1]]],
        [[t[1],  t[1]], [t[1],  p[1]], [t[1],  s1[1]], [t[1],  r[1]], [t[1],  l[1]], [t[1],  s2[1]]],
        [[p[1],  t[1]], [p[1],  p[1]], [p[1],  s1[1]], [p[1],  r[1]], [p[1],  l[1]], [p[1],  s2[1]]],
        [[s1[1], t[1]], [s1[1], p[1]], [s1[1], s1[1]], [s1[1], r[1]], [s1[1], l[1]], [s1[1], s2[1]]],
        [[r[1],  t[1]], [r[1],  p[1]], [r[1],  s1[1]], [r[1],  r[1]], [r[1],  l[1]], [r[1],  s2[1]]],
        [[l[1],  t[1]], [l[1],  p[1]], [l[1],  s1[1]], [l[1],  r[1]], [l[1],  l[1]], [l[1],  s2[1]]],
      ]]

      adjectives = [ adjectives_sanity, adjectives_insanity ]

      context_window = [0, 1, 2, 3, 4, 5]

      row_options    = [0, 1, 2, 3, 4, 5]
      col_options    = [0, 1, 2, 3, 4, 5]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adjective = adjectives[current_sanity][cur_con][cur_row][cur_col][cur_arr].strip

      subjects = [[
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ], [
        [["es",    "es"], ["es",    "es ne"]],
        [["es ne", "es"], ["es ne", "es ne"]],
      ]]
  
      context_window = [0, 1]

      row_options    = [0, 1]
      col_options    = [0, 1]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_subject = subjects[cur_con][cur_row][cur_col][cur_arr]

      ## This covers the verbs that come before the adverbs.
      avo = ["avoir",        "voiray"]
      cou = ["coupe",       "oupecay"]
      ser = ["serrure",       "erruresay"]
      dev = ["deverrouillage", "everrouillageday"]

      verbs_sanity = [[
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
      ], [
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
      ], [
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
      ], [
        [[dev[0], avo[0]], [dev[0], cou[0]], [dev[0], ser[0]], [dev[0], dev[0]]],
        [[avo[0], avo[0]], [avo[0], cou[0]], [avo[0], ser[0]], [avo[0], dev[0]]],
        [[cou[0], avo[0]], [cou[0], cou[0]], [cou[0], ser[0]], [cou[0], dev[0]]],
        [[ser[0], avo[0]], [ser[0], cou[0]], [ser[0], ser[0]], [ser[0], dev[0]]],
      ]]

      verbs_insanity = [[
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
      ], [
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
      ], [
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
      ], [
        [[dev[1], avo[1]], [dev[1], cou[1]], [dev[1], ser[1]], [dev[1], dev[1]]],
        [[avo[1], avo[1]], [avo[1], cou[1]], [avo[1], ser[1]], [avo[1], dev[1]]],
        [[cou[1], avo[1]], [cou[1], cou[1]], [cou[1], ser[1]], [cou[1], dev[1]]],
        [[ser[1], avo[1]], [ser[1], cou[1]], [ser[1], ser[1]], [ser[1], dev[1]]],
      ]]

      verbs = [ verbs_sanity, verbs_insanity]

      # Modifies word genders based on sanity state.
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      # Modifies word genders based on sanity state.
      cur_san = 0

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_verb = verbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      r = ["rapidement.",     "apidementray."]
      l = ["lentement.",    "tementelay."]
      a = ["assurement.",     "surementasay."]
      t = ["tranquillement.", "quillementtranay."]

      adverbs_sanity   = [[
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
      ], [
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
      ], [
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
      ], [
        [[t[0], r[0]], [t[0], l[0]], [t[0], a[0]], [t[0], t[0]]],
        [[r[0], r[0]], [r[0], l[0]], [r[0], a[0]], [r[0], t[0]]],
        [[l[0], r[0]], [l[0], l[0]], [l[0], a[0]], [l[0], t[0]]],
        [[a[0], r[0]], [a[0], l[0]], [a[0], a[0]], [a[0], t[0]]],
      ]]

      adverbs_insanity = [[
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
      ], [
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
      ], [
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
      ], [
        [[t[1], r[1]], [t[1], l[1]], [t[1], a[1]], [t[1], t[1]]],
        [[r[1], r[1]], [r[1], l[1]], [r[1], a[1]], [r[1], t[1]]],
        [[l[1], r[1]], [l[1], l[1]], [l[1], a[1]], [l[1], t[1]]],
        [[a[1], r[1]], [a[1], l[1]], [a[1], a[1]], [a[1], t[1]]],
      ]]

      adverbs     = [ adverbs_sanity, adverbs_insanity ]
      current_sanity  = File.read("_data/npc/dialogue/sanity.txt").to_i # sanity_context.sample

      context_window = [0, 1, 2, 3]
      row_options    = [0, 1, 2, 3]
      col_options    = [0, 1, 2, 3]
      arr_options    = [0, 1]

      cur_con = context_window.sample
      cur_row =    row_options.sample
      cur_col =    col_options.sample
      cur_arr =    arr_options.sample

      chosen_adverb = adverbs[current_sanity][cur_con][cur_row][cur_col][cur_arr]

      current_phrase = "#{chosen_word_class}_#{chosen_noun}_#{chosen_adjective}_#{chosen_subject}_#{chosen_verb}_#{chosen_adverb}".downcase
  
      current_phrase
    end
  end

  class UnitRecycling
    ################################################################################################
    #                                Military Rank Specific FE Burials                             #
    ################################################################################################
    # Here the ranks of male officers && grunts is what designs the burial plot where their ashes #
    # remain for eternity.                                                                         #
    ################################################################################################

    ################################################################################################
    #                                Military Rank Specific FE Burials                             #
    ################################################################################################
    # Here the rank of female officers && grunts is what designates the burial plot where their   #
    # ashes remain for eternity.                                                                   #
    ################################################################################################
    def self.obelisk_de_sama
      old_graveyard = File.read_lines("mce/female/sama_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/sama_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_hikasa
      old_graveyard = File.read_lines("mce/female/hikasa_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/hikasa_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_sana
      old_graveyard = File.read_lines("mce/female/sana_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/sana_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_senpa
      old_graveyard = File.read_lines("mce/female/senpa_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/senpa_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_chana
      old_graveyard = File.read_lines("mce/female/chana_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/chana_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_tuna
      old_graveyard = File.read_lines("mce/female/tuna_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/female/tuna_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    ################################################################################################
    #                                Military Rank Specific AI Burials                             #
    ################################################################################################
    # Here the rank of the intelligent machines final battle is what designates the burial plot    #
    # where their ashes remains for eternity.                                                      #
    ################################################################################################
    def self.obelisk_de_samos
      old_graveyard = File.read_lines("mce/ai/samos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/samos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_hikasos
      old_graveyard = File.read_lines("mce/ai/hikasos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/hikasos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_sanos
      old_graveyard = File.read_lines("mce/ai/sanos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/sanos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_senpos
      old_graveyard = File.read_lines("mce/ai/senpos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/senpos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_chanos
      old_graveyard = File.read_lines("mce/ai/chanos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/chanos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_tunos
      old_graveyard = File.read_lines("mce/ai/tunos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/tunos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_de_kunos
      old_graveyard = File.read_lines("mce/ai/kunos_urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/ai/kunos_urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end
  end

  class DataRecycling
    #################################################################################################################
    #                                                Memoricimetiere                                                #
    #################################################################################################################
    def self.obelisk(old_data)
      old_graveyard = File.read_lines("mce/urn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/urn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_shell(old_data)
      old_graveyard = File.read_lines("mce/surn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/surn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    def self.obelisk_script(old_data)
      old_graveyard = File.read_lines("mce/aurn.txt").shuffle
      size_limit    = old_graveyard.size.to_i
      index = 0

      File.open("mce/aurn.txt", "w") { |f|
        f.puts old_data
      
        size_limit.times do
          f.puts old_graveyard[index]
          
          index = index + 1
        end
      }
    end

    ## Group Burial
    def self.three_plot_burial(father, mother, child)
      buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
      buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
      buried_children = File.read_lines("mce/family/child.txt").shuffle.uniq.sort

      File.open("mce/family/father.txt", "w") { |f|
        f.puts father
        f.puts buried_fathers
      }
  
      File.open("mce/family/mother.txt", "w") { |f|
        f.puts mother
        f.puts buried_mothers
      }
  
      File.open("mce/family/child.txt", "w") { |f|
        f.puts child
        f.puts buried_children
      }
    end

    def self.four_plot_burial(father, mother, brother, sister)
      buried_fathers  = File.read_lines("mce/family/father.txt").shuffle.uniq.sort
      buried_mothers  = File.read_lines("mce/family/mother.txt").shuffle.uniq.sort
      buried_brothers = File.read_lines("mce/family/brother.txt").shuffle.uniq.sort
      buried_sisters  = File.read_lines("mce/family/sister.txt").shuffle.uniq.sort

      File.open("mce/family/father.txt", "w") { |f|
        f.puts father
        f.puts buried_fathers
      }
  
      File.open("mce/family/mother.txt", "w") { |f|
        f.puts mother
        f.puts buried_mothers
      }
  
      File.open("mce/family/brother.txt", "w") { |f|
        f.puts brother
        f.puts buried_brothers
      }

      File.open("mce/family/sister.txt", "w") { |f|
        f.puts sister
        f.puts buried_sisters
      }
    end

    def self.scatter_ashes
      old_graveyard = File.read_lines("mce/urn.txt").uniq.sort
      size_limit    = old_graveyard.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_graveyard[index]
  
        index = index + 1
      end
    end

    def self.scatter_shells
      old_graveyard = File.read_lines("mce/surn.txt").uniq.sort
      size_limit    = old_graveyard.size.to_i
      index         = 0
  
      size_limit.times do
        system("#{old_graveyard[index]}")
  
        index = index + 1
      end
    end

    def self.scatter_script(file_limit)
      old_graveyard = File.read_lines("mce/aurn.txt").uniq.sort
      total_lines = old_graveyard.size.to_i
      index = 0

      total_lines.times do
        if index > file_limit
          abort
        else
          current_line = old_graveyard[index].chomp

          repl_script(current_line)

          index = index + 1
        end
      end
    end

    def self.chopstick(deceased_process, archive_name)
      urn      = File.read_lines("mce/urn.txt")
      urn_size = urn.size.to_i

      sampled_index = rand(urn_size)
      select_bone   = urn[sampled_index]

      archive = <<-HISTORICAL
      #{select_bone}
      HISTORICAL

      File.open(archive_name, "a") { |f|
        f.puts archive
      }

      "Vous est dormie, oyasumi #{deceased_process} de indice #{sampled_index}."
    end

    def self.scatter_three_ashes
      old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
      old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
      old_children = File.read_lines(%Q(mce/family/child.txt)).uniq.sort.shuffle

      size_limit    = old_fathers.size.to_i
      index         = 0
  
      ## Scatters fathers ashes in the wind.
      size_limit.times do
        puts old_fathers[index]
  
        index = index + 1
      end
  
      ## Scatters mothers ashes in the wind
      size_limit    = old_mothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_mothers[index]
  
        index = index + 1
      end

      ## Scatters childrens ashes in the wind.
      size_limit    = old_children.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_children[index]
  
        index = index + 1
      end
    end

    def self.scatter_four_ashes
      old_fathers  = File.read_lines(%Q(mce/family/father.txt)).uniq.sort.shuffle
      old_mothers  = File.read_lines(%Q(mce/family/mother.txt)).uniq.sort.shuffle
      old_brothers = File.read_lines(%Q(mce/family/brother.txt)).uniq.sort
      old_sister   = File.read_lines(%Q(mce/family/sister.txt)).uniq.sort

      size_limit    = old_fathers.size.to_i
      index         = 0
  
      ## Scatters fathers ashes in the wind.
      size_limit.times do
        puts old_fathers[index]
  
        index = index + 1
      end
  
      ## Scatters mothers ashes in the wind
      size_limit    = old_mothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_mothers[index]
  
        index = index + 1
      end

      ## Scatters brothers ashes in the wind.
      size_limit    = old_brothers.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_brothers[index]
  
        index = index + 1
      end

      ## Scatters sisters ashes in the wind.
      size_limit    = old_sister.size.to_i
      index         = 0
  
      size_limit.times do
        puts old_sister[index]
  
        index = index + 1
      end
    end

    def self.yonagumi(current_year, specific_event)
      age_of_yonagumi = 11000.0
  
      age_percent = age_of_yonagumi - current_year
  
      %Q( For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.)

      Obelisk::DataRecycling.obelisk(%Q(For a point of comparison: Yonagumi is #{age_percent} years old as of #{current_year}.))
      Obelisk::DataRecycling.scatter_ashes
    end

    def self.age_comparison(current_year, age_historical, specific_event)
      years_ago = current_year - age_historical
  
      print %Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.)
      puts Obelisk::DataRecycling.yonagumi(2026.0, %Q(#{specific_event}))
      
      Obelisk::DataRecycling.obelisk(%Q(The current year is #{current_year}, #{specific_event} is #{years_ago} years ago.))
    end
  end
end

#################################################################################
#                               Awasunu Functions                               #
#################################################################################
# These are a common set of functions derived from the higher level cousins of  #
# Awasunu and Nuerisupu. Here I'm optimizing the way that machine learning is   #
# done even further than I have been.                                           #
#################################################################################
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
  enclg "Sinon #{noun} nest #{adj1} ou #{adj2}, mais cest #{adj3}."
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
  [[[[a, a], [a, a], [c, a]],[[a, b], [a, b], [b, c]], [[a, c], [a, c], [c, a]]],
   [[[a, b], [a, b], [b, a]], [[b, b], [b, b], [b, b]], [[b, c], [b, c], [c, b]]],
   [[[a, c], [a, c], [a, a]], [[c, b], [c, b], [b, a]], [[c, c], [c, c], [c, c]]]]
end

def selector(a, b, c)
  [a, b, c].sample
end

def lselector(a, b)
  [a, b].sample
end

def osv(o, s, v)
  "#{o} #{s} #{v}, "
end

def sov(s, o, v)
  "#{s} #{o} #{v}."
end

def vos(v, o, s)
  "#{v} #{o} #{s}."
end

def converted_to_odds(cp, ci)
  first_odds = 1 / cp
  second_odds = 1 / (1 - cp)

  puts "#{ci} is #{first_odds} in favor and #{second_odds} against."
end

## This drastically alters the machine learning implementation so that it can be used in the bytecode interpreter.
def bytepre(a1, a2, b1, b2, c1, c2)
  ## Labels
  labels = matrice(a1, b1, c1)

  ## Descriptions
  descriptions = matrice(a2, b2, c2)

  ## Probabilities
  probabilities = matrice(-0.999, -0.125, 0.999)

  lr = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

  nrow = selector(-1, -2, -3)
  ncol = selector(-1, -2, -3)
  narr = selector(-1, -2, -3)

  nlim = lselector(-1, -2)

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
  current_probability  = probabilities[active_row][active_col][active_arr][active_lim] * lr

  # converted_chances    = 1 / current_probability

  current_information  = "[#{current_label}, #{current_descriptions}]"

  print "#{current_information} #{current_probability}\n"

  #converted_chances    = 1 / current_probability

  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)

  current_information = [current_label, current_descriptions, current_probability]
end

def papre_full(a1, a2, b1, b2, c1, c2)
  ## Labels
  labels = matrice(a1, b1, c1)

  ## Descriptions
  descriptions = matrice(a2, b2, c2)

  ## Probabilities
  probabilities = matrice(-0.999, -0.125, 0.999)

  lr = [-0.999, -0.874, -0.449, -0.2245, -0.125, 0.125, 0.2245, 0.449, 0.874, 0.999].sample

  nrow = selector(-1, -2, -3)
  ncol = selector(-1, -2, -3)
  narr = selector(-1, -2, -3)

  nlim = lselector(-1, -2)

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
  current_probability  = probabilities[active_row][active_col][active_arr][active_lim] * lr

  # converted_chances    = 1 / current_probability

  current_information  = "[#{current_label}, #{current_descriptions}]"

  print "#{current_information} #{current_probability}\n"

  #converted_chances    = 1 / current_probability

  File.write("data/statistics/probability/current_probability.txt", "#{current_probability}")
  File.write("data/statistics/label/current_information.txt",       current_information)

  current_information = [current_label, current_descriptions, current_probability]

  converted_to_odds(current_probability, current_information)
end

def papre(a1, a2, b1, b2, c1, c2)
  nodes = Fiber::ExecutionContext::Parallel.new("CORPUS", maximum: 3)

  first_symbol      = a1
  first_description = a2

  second_symbol      = b1
  second_description = b2

  third_symbol       = c1
  third_description  = c2

  nodes.spawn do
    papre_full(first_symbol,  first_description,
               second_symbol, second_description,
               third_symbol,  third_description)
  end

  nodes.spawn do
    papre_full(first_symbol,  first_description,
               second_symbol, second_description,
               third_symbol,  third_description)
  end

  nodes.spawn do
    papre_full(first_symbol,  first_description,
               second_symbol, second_description,
               third_symbol,  third_description)
  end

  nodes
end

def loss
  current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
  current_information = File.read("data/statistics/label/current_information.txt")

  if current_probability > 0.999999999999999999
    current_probability = 0.9 / current_probability
  end
  
  case current_probability
  when 0.003921569000000000..0.287225000000000000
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

def gain
  current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
  current_information = File.read("data/statistics/label/current_information.txt")

  if current_probability > 0.999999999999999999
    current_probability = 0.9 / current_probability
  end
  
  case current_probability
  when 0.003921569000000000..0.287225000000000000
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

def dynamic_guillotine_allocation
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

  if    current_reward_structure == l1_reasses; loss
  elsif current_reward_structure == l2_reasses; 2.times do loss end
  elsif current_reward_structure == l3_reasses; 3.times do loss end
  elsif current_reward_structure == l4_reasses; 4.times do loss end
  else
    loss
  end
end

def dynamic_reward_allocation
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

  if    current_reward_structure == l1_reasses; gain
  elsif current_reward_structure == l2_reasses; 2.times do gain end
  elsif current_reward_structure == l3_reasses; 3.times do gain end
  elsif current_reward_structure == l4_reasses; 4.times do gain end
  else
    gain
  end
end

def dynamic_mode_switcher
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

  if    current_mode == "deposit"; dynamic_reward_allocation
  elsif current_mode == "extract"; dynamic_guillotine_allocation
  else
    dynamic_guillotine_allocation
  end
end

#################################################################################
#                           Atoll Of Damnation Cemetary                         #
#################################################################################
# Atoll De Encaved Cimitiere - "Chemin De Hemetsu", Chemihemetsu. A sinking     #
# island that had once been larger that is known to sink faster in the center   #
# of the atoll. Urban legend has it it was used to enterre execution victims    #
# beheaded by the sword, with war prisoner corpses causing the island to        #
# gradually sink.                                                               #
#################################################################################
def wave_data(wl, wh, wp) # length, height, period
  if wl.nil? || wh.nil? || wp.nil?
    "Erreur: Il y n'est wl, wh, ou wp."

    abort
  else
    "The wave lasted for a period of #{wp}, at a wave length of #{wl} at height of #{wh}."
  end
end

def waterlight_data(ph, pd, ps)
  if ph.nil? || pd.nil? || ps.nil?
    "Erreur: Il y n'est wl, wh, ou wp."

    abort
  else
    "The waterlight has a pole hieght of #{ph}, a pole dpeth of #{pd}, and a stability of #{ps}."
  end
end

def raiteau(*args)
  wavelength, height, period,
  pole_height, pole_depth, pole_stability = args

  pole_stability = pole_stability.tr ")", ""

  waterlight_info = [wave_data(wavelength, height, period), waterlight_data(pole_height, pole_depth, pole_stability)]

  Obelisk::DataRecycling.obelisk(waterlight_info[0])
  Obelisk::DataRecycling.obelisk(waterlight_info[1])
end

def cemetary_metrics(y, x)
  y = y.to_i
  x = x.to_i

  if y.nil? || x.nil?
    puts "Erreur: Il y n'est y ou x."

    abort
  else
    y * x
  end
end

def cavern_metrics(y, x)
  if ph.nil? || pd.nil? || ps.nil?
    puts "Erreur: Il y n'est y ou x."

    abort
  else
    y * x
  end
end

def atoll(*args)
  cemetary_y, cemetary_x, cemetary_d,
  cavern_y, cavern_x, cavern_d = args

  if cemetary_y.nil?
    puts "Erreur: Il y n'est [cemetary Y]"

    abort
  end

  if cemetary_x.nil?
    puts "Erreur: Il y n'est [cemetary X]"

    abort
  end

  if cemetary_d.nil?
    puts "Erreur: Il y n'est [cemetary Z]"

    abort
  end

  if cavern_y.nil?
    puts "Erreur: Il y n'est [cavern Y]"

    abort
  end

  if cavern_x.nil?
    puts "Erreur: Il y n'est [cavern X]"

    abort
  end

  if cavern_d.nil?
    puts "Erreur: Il y n'est [cavern Z]"

    abort
  end

  cavern_d = cavern_d.tr ")", ""

  cemetary_dance = ["Cemetary is #{cemetary_y} by #{cemetary_x} or #{cemetary_metrics(cemetary_y, cemetary_x)} at depth #{cemetary_d}",
                    "Cavern is #{cavern_y} by #{cavern_x} or #{cemetary_metrics(cavern_y, cavern_x)} at depth #{cavern_d}"]

  Obelisk::DataRecycling.obelisk(cemetary_dance[0])
  Obelisk::DataRecycling.obelisk(cemetary_dance[1])
end

def ground_radar(y, x, z, *kwargs)
  if y.nil? || x.nil? || z.nil? || kwargs.nil?
    "Erreur: Il y n'est y, x, z, ou kwargs."

    abort
  else
    features = kwargs

    size_limit = features.size
    index = 0

    size_limit.times do
      selected_feature = features[index]

      puts "#{selected_feature} at #{y} #{x} #{z}"

      Obelisk::DataRecycling.obelisk("#{selected_feature} at #{y} #{x} #{z}")

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def measure_myth(*args)
  if args.nil?
    "Erreur: Il y n'est les values args."

    abort
  else
    a1, a2, b1, b2, c1, c2, search_space = args

    search_space = search_space.to_i

    search_space.times do
      counterfact_selection(a1, a2, b1, b2, c1, c2)

      dynamic_mode_switcher
    end

    caction("reality", "partially mythological", "mythological")
  end
end

def loup_de_foret(wolf_count, *kwargs)
  if wolf_count.nil? || kwargs.nil?
    "Erreur: Il y n'est les values wolf_count ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise wolf count should be #{wolf_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def black_sheep(sheep_count, *kwargs)
  if sheep_count.nil? || kwargs.nil?
    "Erreur: Il y n'est les values sheep_count ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise sheep count should be #{sheep_count}. The current anomaly is that shouldn't be in this #{current_location} is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

def tree_count(tree_number, *kwargs)
  if tree_number.nil? || kwargs.nil?
    "Erreur: Il y n'est les values tree_number ou kwargs."

    abort
  else
    anomalous_features = kwargs

    size_limit = anomalous_features.size.to_i
    index = 0

    size_limit.times do
      current_anomaly = anomalous_features[index]

      new_iteration = current_anomaly.size
      new_index = 0

      new_iteration.times do
        puts "The precise tree count should be #{tree_number}. The current anomaly is that shouldn't be buried here is #{current_anomaly[new_index]}"
 
        urn_logic = "The precise tree count should be #{tree_number}. The current anomaly is that shouldn't be buried here is #{current_anomaly[new_index]}"

        Obelisk::DataRecycling.obelisk(urn_logic)

        new_index = new_index + 1
      end

      index = index + 1
    end

    Obelisk::DataRecycling.scatter_ashes
  end
end

################################################################################################
#                                Who What When Where Why How                                   #
################################################################################################
def nom(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [A]"

    abort
  else
    ## pushs who to the obelisk.
    Obelisk::DataRecycling.obelisk("Mes nom est #{a}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/nomdata.awa", "a") { |f|
      f.puts <<-NOMDATA
      nom a
      NOMDATA
    }
  end
end

def buttai(b)
  b = b.tr ")", ""

  if b.nil?
    "Erreur: Il y n'est un value [B]"

    abort
  else
    ## pushs what to the obelisk.
    Obelisk::DataRecycling.obelisk("C'est un/une #{b}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/buttaidata.awa", "a") { |f|
      f.puts <<-BUTTAIDATA
      buttai b
      BUTTAIDATA
    }
  end
end

def temps(c)
  c = c.tr ")", ""

  if c.nil?
    "Erreur: Il y n'est un value [C]"

    abort
  else
    ## pushs when to the obelisk.
    Obelisk::DataRecycling.obelisk("Le temp est #{c}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/tempsdata.awa", "a") { |f|
      f.puts <<-TEMPSDATA
      temps c
      TEMPSDATA
    }
  end
end

# nda nde ndi ndo ndu
def fukin(d)
  d = d.tr ")", ""

  if d.nil?
    "Erreur: Il y n'est un value [d]"

    abort
  else
    ## pushs when to the obelisk.
    Obelisk::DataRecycling.obelisk("Je suis en le voisinage de #{d}.")

    ## Scatters the ashes by shuffling, removing duplicates, && resorting remains.
    Obelisk::DataRecycling.scatter_ashes

    File.open("scripts/awamachine/fukindata.awa", "a") { |f|
      f.puts <<-FUKINDATA
      temps c
      FUKINDATA
    }   
  end
end

def motif(e)
  e = e.tr ")", ""

  if e.nil?
    "Erreur: Il y n'est un value [e]"

    abort
  else
    puts "Mes raison pour ce est #{e}."
  end
end

def hono(f)
  f = f.tr ")", ""

  if f.nil?
    "Erreur: Il y n'est un value [f]"

    abort
  else
    puts "Mois methode pour le fabrication mes objectifs est #{f}."
  end
end

def jiko(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n'est un value [a b c]"

    abort
  else
    puts "Vous avoir damande moi #{a} a propos #{b} par #{c}."
  end
end

## Unite specific people at a time && place
def unir(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n'est un value [a b c]"

    abort
  else
    puts "Je avoir unif avec #{a} avec #{b} a #{c}."
  end
end

def genkei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [a]"

    abort
  else
    puts "Je suis un etudiant a propos #{a}."
  end
end

def musee_comprime(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [a]"

    abort
  else
    puts "Cette musee comprime #{a}."
  end
end

# That is a black expanse / remodel.
def noremodei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [a]"

    abort
  else
    puts "Cette #{a} est noermodeios."
  end
end

def ninom(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [a]"

    abort
  else
    puts "Mes nom est ne #{a}."
  end
end

def nibuttai(b)
  b = b.tr ")", ""

  if b.nil?
    "Erreur: Il y n'est un value [b]"

    abort
  else
    puts "C'est non un/une #{b}."
  end
end

def netemps(c)
  c = c.tr ")", ""

  if c.nil?
    "Erreur: Il y n'est un value [c]"

    abort
  else
    puts "Le temp est ne #{c}."
  end
end

def nifukin(d)
  d = d.tr ")", ""

  if d.nil?
    "Erreur: Il y n'est un value [d]"

    abort
  else
    puts "Je suis ne en le voisinage de #{d}."
  end
end

def nemotif(e)
  e = e.tr ")", ""

  if e.nil?
    "Erreur: Il y n'est un value [e]"

    abort
  else
    puts "Mes raison pour ce est ne #{e}."
  end
end

def nihono(f)
  f = f.tr ")", ""

  if f.nil?
    "Erreur: Il y n'est un value [f]"

    abort
  else
    puts "Mois methode pour le fabrication mes objectifs est ne #{f}."
  end
end

## Disunification
def neunir(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n'est un value [a b c]"

    abort
  else
    puts "Je ne avoir unif avec #{a} avec #{b} a #{c}."
  end
end

def nijiko(a, b, c)
  c = c.tr ")", ""

  if a.nil? || b.nil? || c.nil?
    "Erreur: Il y n'est un value [a b c]"

    abort
  else
    puts "Vous ne avoir damande moi #{a} a propos #{b} par #{c}."
  end
end

def nigenkei(a)
  a = a.tr ")", ""

  if a.nil?
    "Erreur: Il y n'est un value [a]"

    abort
  else
    puts "Je suis ne un etudiant a propos #{a}."
  end
end

#################################################################################
#                          Clothing Types [ Low Level ]                         #
#################################################################################
## Natural language outfit descriptions.
def arc(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le archette est #{color}, #{shape}, et #{size}."
end

def cor(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le corset est #{color}, #{shape}, et #{size}."
end

def jup(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "La jupe est #{color}, #{shape}, et #{size}."
end

def bas(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le sabots de bois est #{color}, #{shape}, et #{size}."
end

def sab(*args)
  color, shape, size = args

  size = size.tr ")", ""

  puts "Le sab est #{color}, #{shape}, et #{size}."
end

######################################################################################
#                            Empilation Command Structure                            #
######################################################################################
def wasbace(input, file_name)
  multibytes = input.split(" ")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empstr(input, file_name)
  multibytes = input.split("")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empnib(*kargs)
  multibytes = kargs
  size_limit = multibytes.size
  index      = 0

  File.open("empile_test.nue", "w") { |f|
    f.puts "cstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "pstack"
    f.puts "cstack"
  }
end

def empint(input, file_name)
  terminators = ["", ]

  multibytes = input.split("")
  size_limit = multibytes.size
  index      = 0

  File.open(file_name, "w") { |f|
    f.puts "zstack"

    size_limit.times do
      f.puts multibytes[index]

      index = index + 1
    end

    f.puts "istack"
    f.puts "zstack"
  }
end

######################################################################################
#                            Interpreters And Interactivia                           #
######################################################################################
def nuebyte_repl
  puts "Welcome to the Nuebyte Interpreter, compiled on Linux."

  loop do
    print " >>> "
    line = gets.not_nil!.chomp

    repl_script(line)
  end
end

def from_script
  file_name = ARGV[0].to_s

  script      = File.read_lines("#{file_name}")
  total_lines = script.size.to_i
  index = 0

  total_lines.times do
    current_line = script[index].chomp

    repl_script(current_line)

    index = index + 1
  end
end

def repl_script(line)
  istack = File.read_lines("data/istack/istack.txt")
  sstack = File.read_lines("data/sstack/sstack.txt")

  statement = line

  # Checks for function names && does further processing.
  if statement == "cls"; system("clear")

  # Checks for numbers
  elsif statement ==  "0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
  elsif statement == "-9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

  # Checks for letters.
  elsif statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "B"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "C"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "D"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "E"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "F"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "G"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "H"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "I"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "J"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "K"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "L"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "M"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "N"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "O"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "P"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "R"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "S"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "T"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "U"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "V"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "W"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "X"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "Z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "a"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "b"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "c"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "d"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "e"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "f"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "g"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "h"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "i"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "j"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "k"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "l"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "m"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "o"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "p"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "r"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "s"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "t"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "u"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "v"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "w"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "x"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == " "; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "_"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  elsif statement == "ba" # Nibaito
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "be"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "bi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "bo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "bu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ca"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ce"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ci"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "co"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "cu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "da"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "de"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "di"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "do"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "du"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ga"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ge"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "gi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "go"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "gu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ha"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "he"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "hi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ho"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "hu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ka"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ke"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ki"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ko"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ku"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "wa"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "we"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "wi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "wo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "wu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pa"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "po"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "pu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "qa"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "qe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "qi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "qo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "qu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ta"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "te"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ti"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "to"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "tu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "va"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ve"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "vi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "vo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "vu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "za"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "ze"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "zi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "zo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "zu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jna" # Mitsubaito
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jne"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jni"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jno"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "jnu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfa"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "sfu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "xa"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "xe"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "xi"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "xo"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "xu"
    File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Search Space
  elsif statement == "two"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "2" }
  elsif statement == "fro"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "4" }
  elsif statement == "six"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "6" }
  elsif statement == "eit"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "8" }

  ## Prime Numbers
  elsif statement == "tre"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "3" }
  elsif statement == "fiv"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "5" }
  elsif statement == "sev"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "7" }
  elsif statement == "nin"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "9" }

  ## symbols
  elsif statement == "("; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ")"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ":"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "\n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts "
" }

  elsif statement ==          "."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==         ".."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==        "..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==        "..|"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==       "..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==      "..|.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==     "..|..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==    "..|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==   "..|....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement ==  "..|......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|......."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||||...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..||||||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|||||||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|.|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|.||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|..||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".|.|...||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "..|..|..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == ".||.||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "|||.|||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "||.|||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
  elsif statement == "||...||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

  ## Stack Mananagement
  elsif statement ==     "pstack";
    old_sstack_index = 0
    old_sstack       = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size  = old_sstack.size.to_i

    total_values = [] of String
    total_size   = 0
    total_index  = 0

    old_sstack_size.times do
    new_value = old_sstack[old_sstack_index]

    total_values = total_values.push(new_value)
      total_size = total_size + 1

      old_sstack_index = old_sstack_index + 1
    end

    total_size.times do
      print total_values[total_index].chomp

      total_index = total_index + 1
    end

    puts " "
  elsif statement == "cstack"
    File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
  elsif statement == "istack";
    old_istack_index = 0
    old_istack       = File.read_lines("data/istack/istack.txt")
    old_istack_size  = old_istack.size.to_i

    total_values = [] of Int64

    old_istack_size.times do
      new_value = old_istack[old_istack_index].strip
      new_value = new_value.to_i

      total_values = total_values.push(new_value)

      old_istack_index = old_istack_index + 1
    end

    puts total_values.sum
  elsif statement == "zstack"
    File.open("data/istack/istack.txt", "w") { |f| }
  elsif statement == "ext"
    abort

  else
    ####################################################################################################
    #                                      Primary Lisp Interpreter                                    #
    ####################################################################################################
    statement = statement.tr %Q("), %Q()
    statement = statement.tr ")", %Q()

    statement = statement.split(" ")
    final_token = statement[-1]
    subtoken    = final_token.split("")
      
    size_limit = statement.size.to_i 

    if    statement[0] == "#"
    elsif statement[0] == ";"
    elsif statement[0] == "//"
    elsif statement[0] == "--"
    elsif statement[0] == ""
    elsif statement[0] == "
"
    # Legacy Encrire
    elsif statement[0] == "(enc"
      size_limit = statement.size.to_i
      index = 0

      size_limit.times do
        if    statement[index] == "(enc"
        else
          expression = statement[index].tr ")", ""

          print "#{expression} "
        end

        index = index + 1
      end
        
      puts " "

    ## Everything Else
    elsif statement[0] == "(encf"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      empstr("#{new_stm1} #{new_stm2}", new_stm3)
    elsif statement[0] == "(dun"
      num_one = statement[1].to_i

      num_two = statement[2].tr ")", ""
      num_two = statement[2].to_i

      numbers = [num_one, num_two] of Int64

      puts " => #{numbers.sum}"
    elsif statement[0] == "(trn"
      num_one = statement[1].to_i

      num_two = statement[2].to_i

      num_tre = statement[3].tr ")", ""
      num_tre = statement[3].to_i

      numbers = [num_one, num_two, num_tre] of Int64

      puts " => #{numbers.sum}"
    elsif statement[0] == "(shn"
      smaller_percent = statement[1].to_f
      larger_percent  = statement[2].to_f

      surprise = smaller_percent / larger_percent

      puts " => #{surprise}"
    elsif statement[0] == "(gcb" # Get color count for any given color palette.
      power = 2

      bit_size      = statement[1].tr ")", ""
      bit_size      = bit_size.to_i

      data = [power, bit_size] of Int64

      total_size = power**bit_size

      puts total_size
    elsif statement[0] == "(gcc" # Get color count for any given color palette.
      power = 2
      bit_size      = statement[1].to_i

      if bit_size > 48
        puts "Error: Bit Size To High"
      else
        channel_count = statement[2].tr ")", ""
        channel_count = channel_count.to_i

        data = [power, bit_size, channel_count] of Int64

        total_size = ((data[0] ** data[1]) * data[2]) #.to_s

        puts " => For any given channel of #{power**bit_size} colors, factoring all channels: #{total_size}."
      end

    ## Atoll
    elsif statement[0] == "(rae"
      raiteau(statement[1], statement[2], statement[3],
              statement[4], statement[5], statement[6])
    elsif statement[0] == "(ato"
      atoll(statement[1], statement[2], statement[3],
            statement[4], statement[5], statement[6])
    elsif statement[0] == "(gro"
      y = statement[1].to_i
      x = statement[2].to_i
      z = statement[3].to_i

      vault_one = statement[4]
      vault_two = statement[5]
      vault_tre = statement[6]

      ground_radar(y, x, z, [ vault_one, vault_two, vault_tre ])

    ## Investigatif
    elsif statement[0] == "(nom"
      nom(statement[1])
    elsif statement[0] == "(but"
      buttai(statement[1])
    elsif statement[0] == "(tem"
      temps(statement[1])
    elsif statement[0] == "(fuk"
      fukin(statement[1])
    elsif statement[0] == "(mot"
      motif(statement[1])
    elsif statement[0] == "(hon"
      hono(statement[1])
    elsif statement[0] == "(jik"
      jiko(statement[1], statement[2], statement[3])

    ## Clothing Types
    elsif statement[0] == "(arc"
      arc(statement[1], statement[2], statement[3])
    elsif statement[0] == "(cor"
      cor(statement[1], statement[2], statement[3])
    elsif statement[0] == "(jup"
      jup(statement[1], statement[2], statement[3])
    elsif statement[0] == "(bas"
      bas(statement[1], statement[2], statement[3])
    elsif statement[0] == "(sab"
      sab(statement[1], statement[2], statement[3])

    ## Obelisk Mechanics
    elsif statement[0] == "(obe1"
      trimmed_token = statement[1].tr ")", ""

      Obelisk::DataRecycling.obelisk(trimmed_token)
    elsif statement[0] == "(obe2"
      trimmed_token = statement[2].tr ")", ""

      new_string = statement[1] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe3"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe4"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe5"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe6"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obe7"
      trimmed_token = statement[3].tr ")", ""

      new_string = statement[1] + " " + statement[2] + " " + statement[3] + " " + statement[4] + " " + statement[5] + " " + statement[6] + trimmed_token

      Obelisk::DataRecycling.obelisk(new_string)
    elsif statement[0] == "(obebyte"

      new_script = <<-OBESCRIPT
      (bytepre #{statement[1]} #{statement[2]} #{statement[3]} #{statement[4]} #{statement[5]} #{statement[6]})
      (dms #{statement[7]})
      OBESCRIPT

      Obelisk::DataRecycling.obelisk_script(new_script)
    elsif statement[0] == "(obetorigaru"

      new_script = <<-OBESCRIPT
      (torigaru :garou_une #{statement[1]} :garou_deux #{statement[2]} :garou_trois #{statement[3]})
      (dms #{statement[4]})
      OBESCRIPT

      Obelisk::DataRecycling.obelisk_script(new_script)

    elsif statement[0] == "(obespon"
      person_one_left_finger  = statement[1]
      person_one_right_finger = statement[2]
      person_two_left_finger  = statement[3]
      person_two_right_finger = statement[4].tr ")", ""

      two_magic_tricks = "(spon #{person_one_left_finger} #{person_one_right_finger} #{person_two_left_finger} #{person_two_right_finger})"

      Obelisk::DataRecycling.obelisk_script(two_magic_tricks)
    elsif statement[0] == "(sca"
      search_space = statement[1].tr ")", ""
      search_space = statement[1].size.to_i

      search_space.times do
        Obelisk::DataRecycling.scatter_ashes
      end
    elsif statement[0] == "(snu"
      search_space = statement[1].tr ")", ""
      search_space = statement[1].size.to_i

      file_limit = statement[2].tr ")", ""
      file_limit = file_limit.to_i

      search_space.times do
        Obelisk::DataRecycling.scatter_script(file_limit)
      end

    ############################################################################################
    #                                 Prolog Like Declarative Logic                            #
    ############################################################################################
    # This declares statements in different word orders for different kinds of logical         #
    # logical operations are aren't related to pure string operations.                         #
    ############################################################################################
    elsif statement[0] == "(obf"
      object  = statement[1].tr "(", ""
      subject = statement[2].tr ",", ""
      verb    = statement[3].tr ")", ""

      if object.nil?
        puts "Erreur: Il y n'est un objet."
      end

      if subject.nil?
        puts "Erreur: Il y n'est un sujet."
      end

      if verb.nil?
        puts "Erreur: Il y n'est un verb."
      end

      print osv(object, subject, verb)
    elsif statement[0] == "(suf"
      subject = statement[1].tr "(", ""
      object  = statement[2].tr ",", ""
      verb    = statement[3].tr ")", ""

      if subject.nil?
        puts "Erreur: Il y n'est un sujet."
      end

      if object.nil?
        puts "Erreur: Il y n'est un objet."
      end

      if verb.nil?
        puts "Erreur: Il y n'est un verb."
      end

      puts sov(subject, object, verb)
    elsif statement[0] == "(vof"
      verb    = statement[1].tr "(", ""
      object  = statement[2].tr ",", ""
      subject = statement[3].tr ")", ""

      if verb.nil?
        puts puts "Erreur: Il y n'est un verb."
      end

      if object.nil?
        puts "Erreur: Il y n'est un objet."
      end

      if subject.nil?
        puts "Erreur: Il y n'est un sujet."
      end

      puts vos(verb, object, subject)
    elsif statement[0] == "(opre"

      # First OSV
      object1  = statement[1].tr "(", ""
      object1  = object1.tr ")", ""

      subject1 = statement[2].tr ",", ""
      subject1 = subject1.tr "(", ""
      subject1 = subject1.tr ")", ""

      verb1 = statement[3].tr ")", ""
      verb1 = verb1.tr ")", ""

      if object1.nil?
        puts "Erreur: Il y n'est un objet 1."
      end

      if subject1.nil?
        puts "Erreur: Il y n'est un sujet 1."
      end

      if verb1.nil?
        puts "Erreur: Il y n'est un verb 1."
      end

      # Second OSV
      object2 = statement[4].tr "(", ""
      object2 = object2.tr ")", ""

      subject2 = statement[5].tr ",", ""
      subject2 = subject2.tr "(", ""
      subject2 = subject2.tr ")", ""

      verb2 = statement[6].tr ")", ""
      verb2 = verb2.tr ")", ""

      if object2.nil?
        puts "Erreur: Il y n'est un objet 2."
      end

      if subject2.nil?
        puts "Erreur: Il y n'est un sujet 2."
      end

      if verb2.nil?
        puts "Erreur: Il y n'est un verb 2."
      end

      # Third OSV
      object3 = statement[7].tr "(", ""
      object3 = object3.tr ")", ""

      subject3 = statement[8].tr ",", ""
      subject3 = subject3.tr "(", ""
      subject3 = subject3.tr ")", ""

      verb3 = statement[9].tr ")", ""
      verb3 = verb3.tr ")", ""

      if object3.nil?
        puts "Erreur: Il y n'est un objet 3."
      end

      if subject3.nil?
        puts "Erreur: Il y n'est un sujet 3."
      end

      if verb3.nil?
        puts "Erreur: Il y n'est un verb 3."
      end

      a = osv(object1, subject1, verb1)
      b = osv(object2, subject2, verb2)
      c = osv(object3, subject3, verb3)

      bytepre(:osv_une, a, :osv_deux, b, :osv_trois, c)

    ############################################################################################
    #                                      Game Mechanics                                      #
    ############################################################################################
    elsif statement[0] == "(slp"
      wait_tick = statement[1].tr ")", ""
      wait_tick = wait_tick.to_i

      sleep wait_tick.seconds
    elsif statement[0] == "(fwt)"
      gets.not_nil!.chomp

    ############################################################################################
    #                                  Targeted Hallucinations                                 #
    ############################################################################################
    # This allows the developer to do controlled or targeted hallucinations rather than the    #
    # model completely letting loose and having factually innaccurate data trickle throughout  #
    # the rest of the program.                                                                 #
    ############################################################################################
    elsif statement[0] == "(spon"
      person_one_left_finger  = statement[1]
      person_one_right_finger = statement[2]
      person_two_left_finger  = statement[3]
      person_two_right_finger = statement[4].tr ")", ""

      Filters.ocasbesce(person_one_left_finger, person_one_right_finger,
                        person_two_left_finger, person_two_right_finger)

    elsif statement[0] == "(prespon"
      trimmed_datapoint = statement[12].tr ")", ""

      Filters.predict_spoons(statement[1],  statement[2],  statement[3],      statement[4],
                             statement[5],  statement[6],  statement[7],      statement[8],
                             statement[9], statement[10], statement[11], trimmed_datapoint)

    # Machine Learning Mechanics
    elsif statement[0] == "(bytepre"
      first_symbol      = statement[1]
      first_description = statement[2]

      second_symbol      = statement[3]
      second_description = statement[4]

      third_symbol       = statement[5]
      third_description  = statement[6]

      bytepre(first_symbol, first_description,
              second_symbol, second_description,
              third_symbol, third_description)

    elsif statement[0] == "(byteques"
      first_symbol  = statement[1]; first_description = statement[2]
      second_symbol = statement[3]; second_description = statement[4]
      third_symbol  = statement[5]; third_description  = statement[6]

      bytepre(first_symbol, first_description,
              second_symbol, second_description,
              third_symbol, third_description)

      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f

      TreeStructure.inference(current_probability, [statement[7],  statement[8],
                                                    statement[9], statement[10],
                                                                  statement[11]])
    elsif statement[0] == "(papre"
      first_symbol      = statement[1]
      first_description = statement[2]

      second_symbol      = statement[3]
      second_description = statement[4]

      third_symbol       = statement[5]
      third_description  = statement[6].tr ")", ""

      papre(first_symbol, first_description,
            second_symbol, second_description,
            third_symbol, third_description)
    elsif statement[0] == "(dms"
      search_limit = statement[1].tr ")", ""
      search_limit = search_limit.to_i

      search_limit.times do
        dynamic_mode_switcher
      end

      current_probability = File.read("data/statistics/probability/current_probability.txt").to_f
      current_information = File.read("data/statistics/label/current_information.txt")

      first_odds = 1 / current_probability
      second_odds = 1 / (1 - current_probability)

      puts "#{current_information} is #{first_odds} in favor and #{second_odds} against."

    ##############################################################################################
    #                                         Metaempilation                                     #
    ##############################################################################################
    # This is for creating new scripts that do empilation, the distinction being that these      #
    # are written to nuebyte script rather than directly to crystal and compiled. Standard math  #
    # empilation writes to the stack directly, while metaempilation uses Nuescript as its IR     #
    # representation.                                                                            #
    ##############################################################################################
    elsif statement[0] == "(es2"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      empstr("#{new_stm1} #{new_stm2}", new_stm3)
    elsif statement[0] == "(es3"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3}", new_stm4)
    elsif statement[0] == "(es4"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3} #{new_stm4}", new_stm5)
    elsif statement[0] == "(es5"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      new_stm6 = statement[6].tr "(", ""
      new_stm6 = new_stm6.tr ")", ""

      empstr("#{new_stm1} #{new_stm2} #{new_stm3} #{new_stm4} #{new_stm5}", new_stm6)

    #######################################################################################
    #                                   Legacy Empilation                                 #
    #######################################################################################
    elsif statement[0] == "(empint2" # (empint2 do_math 7 -3)
      file_name = statement[1]

      first_int = statement[2].tr "(", ""
      first_int = first_int.tr ")", ""
      first_int = first_int.to_i

      second_int = statement[3].tr ")", ""
      second_int = second_int.tr ")", ""
      second_int = second_int.to_i

      calculation = <<-CALCULATE
      require "./src/nuebyte"

      stack_script("zstack")
      stack_script("#{first_int}")
      stack_script("#{second_int}")
      stack_script("istack")
      stack_script("zstack")
      CALCULATE

      File.open("#{file_name}.cr", "w") { |f|
        f.puts calculation
      }
    elsif statement[0] == "(empint3"
      file_name = statement[1]

      first_int = statement[2].tr "(", ""
      first_int = first_int.tr ")", ""
      first_int = first_int.to_i

      second_int = statement[3].tr ")", ""
      second_int = second_int.tr ")", ""
      second_int = second_int.to_i

      third_int = statement[4].tr "(", ""
      third_int = third_int.tr ")", ""
      third_int = third_int.to_i

      calculation = <<-CALCULATE
      require "./src/nuebyte"

      stack_script("zstack")
      stack_script("#{first_int}")
      stack_script("#{second_int}")
      stack_script("#{third_int}")
      stack_script("istack")
      stack_script("zstack")
      CALCULATE

      File.open("#{file_name}.cr", "w") { |f|
        f.puts calculation
      }
    elsif statement[0] == "(doempint2" # (doempint2 new_math 7 -3)
      function_name = statement[1]
      file_name     = statement[2]
      number_one    = statement[3]
      number_two    = statement[4]

      empstr = <<-EMPILATION
      #{function_name} #{file_name} #{number_one} #{number_two}
      EMPILATION

      File.open("scripts/empiled_maths.nue", "a") { |f|
        f.puts empstr
      }
    elsif statement[0] == "(doempint3"
      function_name = statement[1]
      file_name     = statement[2]

      number_one    = statement[3].tr "(", ""
      number_one    = number_one.tr ")", ""

      number_two    = statement[3].tr "(", ""
      number_two    = number_two.tr ")", ""

      number_tre    = statement[4]

      empstr = <<-EMPILATION
      #{function_name} #{file_name} #{number_one} #{number_two} #{number_tre}
      EMPILATION

      File.open("scripts/empiled_maths.nue", "a") { |f|
        f.puts empstr
      }

    #######################################################################################
    #                                    Empile Nombres                                   #
    #######################################################################################
    elsif statement[0] == "(en2"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i

      file_name = statement[3].tr ")", ""

      empint("#{new_number1} #{new_number2}", file_name)
    elsif statement[0] == "(en3"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i

      file_name = statement[4].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3}", file_name)
    elsif statement[0] == "(en4"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i
      new_number4 = statement[4].to_i

      file_name = statement[5].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3} #{new_number4}", file_name)
    elsif statement[0] == "(en5"
      new_number1 = statement[1].to_i
      new_number2 = statement[2].to_i
      new_number3 = statement[3].to_i
      new_number4 = statement[4].to_i

      new_number5 = statement[5].to_i

      file_name = statement[6].tr ")", ""

      empint("#{new_number1} #{new_number2} #{new_number3} #{new_number4} #{new_number5}", file_name)

    #######################################################################################
    #                                Nibaito And Mitsubaito                               #
    #######################################################################################
    # This is an experimental for of empiled code that allows for empiling sets of        #
    # consonant and vowel clusters.                                                       #
    #######################################################################################
    elsif statement[0] == "(empnib"
      new_stm1 = statement[1].tr "(", ""
      new_stm1 = new_stm1.tr ")", ""

      new_stm2 = statement[2].tr "(", ""
      new_stm2 = new_stm2.tr ")", ""

      new_stm3 = statement[3].tr "(", ""
      new_stm3 = new_stm3.tr ")", ""

      new_stm4 = statement[4].tr "(", ""
      new_stm4 = new_stm4.tr ")", ""

      new_stm5 = statement[5].tr "(", ""
      new_stm5 = new_stm5.tr ")", ""

      new_stm6 = statement[6].tr "(", ""
      new_stm6 = new_stm6.tr ")", ""

      empnib(new_stm1, new_stm2, new_stm3, new_stm4, new_stm5, new_stm6)

    #######################################################################################
    #                       Culturally Specific Idiomatic Expressions                     #
    #######################################################################################
    elsif statement[0] == "(torigaru"
      wolf_one = statement[1]
      wolf_two = statement[2]
      wolf_tre = statement[3].tr ")", ""

      # The loup-garou one remembers in cursed places that were once sacred.
      bytepre(:tgo_une,   statement[1],
              :tgo_deux,  statement[2],
              :tgo_trois, statement[3])

    #elsif statement[0] == "(wasbace" # An uncommon morse code format for hearing voices of the dead.
    #  file_name = statement[1]

    #  first_phoneme = statement[2].tr "("
    #  first_phoneme = first_phoneme.tr ")"

    #  second_phoneme = statement[3].tr "("
    #  second_phoneme = second_phoneme.tr ")"

    #  third_phoneme = statement[4].tr "("
    #  third_phoneme = third_phoneme.tr ")"

    #  fourth_phoneme = statement[5].tr "("
    #  fourth_phoneme = fourth_phoneme.tr ")"

    #  fifth_phoneme = statement[6].tr "("
    #  fifth_phoneme = fifth_phoneme.tr ")"

    #  sixth_phoneme = statement[7].tr "("
    #  sixth_phoneme = sixth_phoneme.tr ")"

    #  wasbace()
    elsif statement[0] == "(ext)"
      abort
    else
      "Error: No such function."
    end
  end
end

def stack_script(line)
  #istack_index = 0
  old_istack      = File.read_lines("data/istack/istack.txt")
  #old_istack_size = old_istack.size.to_i
  istack          = [] of Int64

  #sstack_index    = 0
  old_sstack      = File.read_lines("data/sstack/sstack.txt")
  #old_sstack_size = old_sstack.size.to_i
  sstack   = [] of String

  statement = line.chomp

  if statement.class == String
    if statement == "cls"; system("clear")

    # Checks for numbers
    elsif statement ==  "0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
    elsif statement == "-9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

    # Checks for letters.
    elsif statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "B"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "C"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "D"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "E"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "F"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "G"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "H"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "I"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "J"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "K"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "L"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "M"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "N"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "O"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "P"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "R"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "S"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "T"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "U"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "V"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "W"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "X"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "Z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "a"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "b"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "c"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "d"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "e"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "f"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "g"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "h"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "i"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "j"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "k"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "l"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "m"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "o"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "p"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "r"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "s"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "t"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "u"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "v"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "w"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "x"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == " "; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "_"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Function names
    elsif statement == "(enc";
    elsif statement == ""

    elsif statement ==          "."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==         ".."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==        "..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==        "..|"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==       "..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==      "..|.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==     "..|..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==    "..|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==   "..|....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement ==  "..|......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|......."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||||...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..||||||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|||||||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|.|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|.||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|..||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".|.|...||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "..|..|..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == ".||.||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "|||.|||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "||.|||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
    elsif statement == "||...||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

    ## Stack Mananagement
    elsif statement ==     "pstack";
      old_sstack_index = 0
      old_sstack       = File.read_lines("data/sstack/sstack.txt")
      old_sstack_size  = old_sstack.size.to_i

      total_values = [] of String
      total_size   = 0
      total_index  = 0

      old_sstack_size.times do
        new_value = old_sstack[old_sstack_index]

        total_values = total_values.push(new_value)
        total_size = total_size + 1

        old_sstack_index = old_sstack_index + 1
      end

      total_size.times do
        print total_values[total_index].chomp

        total_index = total_index + 1
      end

      puts " "
    elsif statement == "cstack"
      File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
    elsif statement == "istack";
      old_istack_index = 0
      old_istack       = File.read_lines("data/istack/istack.txt")
      old_istack_size  = old_istack.size.to_i

      total_values = [] of Int64

      old_istack_size.times do
        new_value = old_istack[old_istack_index].strip
        new_value = new_value.to_i

        total_values = total_values.push(new_value)

        old_istack_index = old_istack_index + 1
      end

      puts total_values.sum
    elsif statement == "zstack"
      File.open("data/istack/istack.txt", "w") { |f| }
    elsif statement == "ext"
      abort
    else
      puts "Error: Unrecognized statement."
    end
  else
    puts "Error: Unrecognized token."
  end
end

def stack_language
  index = 0

  system("clear")

  puts "Welcome to my stack language."

  loop do
    old_istack      = File.read_lines("data/istack/istack.txt")
    old_istack_size = old_istack.size.to_i

    old_sstack      = File.read_lines("data/sstack/sstack.txt")
    old_sstack_size = old_sstack.size.to_i

    print " >>> "
    statement = gets.not_nil!.chomp

    if statement.class == String
      if statement == "cls"; system("clear")

      # Checks for numbers
      elsif statement ==  "0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-0"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-1"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-2"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-3"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-4"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-5"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-6"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-7"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-8"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }
      elsif statement == "-9"; File.open("data/istack/istack.txt", "a") { |f| f.puts statement }

      # Checks for letters.
      elsif statement == "A"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "B"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "C"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "D"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "E"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "F"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "G"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "H"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "I"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "J"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "K"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "L"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "M"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "N"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "O"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "P"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "Q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "R"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "S"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "T"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "U"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "V"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "W"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "X"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "Y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "Z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "a"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "b"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "c"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "d"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "e"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "f"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "g"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "h"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "i"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "j"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "k"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "l"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "m"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "n"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "o"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "p"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "q"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "r"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "s"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "t"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "u"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "v"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "w"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "x"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "y"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "z"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == " "; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

      elsif statement ==          "."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==         ".."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==        "..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==        "..|"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==       "..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==      "..|.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==     "..|..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==    "..|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==   "..|....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement ==  "..|......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..|......."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..||......"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..|||....."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..||||...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..|||||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..||||||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..|||||||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == ".|.|.|...."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == ".|.|.||..."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == ".|.|..||.."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == ".|.|...||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "..|..|..|."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == ".||.||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "|||.|||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "||.|||.||."; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }
      elsif statement == "||...||.||"; File.open("data/sstack/sstack.txt", "a") { |f| f.puts statement }

      ## Stack Mananagement
      elsif statement ==     "pstack";
        old_sstack_index = 0
        old_sstack       = File.read_lines("data/sstack/sstack.txt")
        old_sstack_size  = old_sstack.size.to_i

        total_values = [] of String
        total_size   = 0
        total_index  = 0

        old_sstack_size.times do
          new_value = old_sstack[old_sstack_index]

          total_values = total_values.push(new_value)
          total_size = total_size + 1

          old_sstack_index = old_sstack_index + 1
        end

        total_size.times do
          print total_values[total_index].chomp

          total_index = total_index + 1
        end

        puts " "
      elsif statement == "cstack"
        File.open("data/sstack/sstack.txt", "w") { |f| f.puts "" }
      elsif statement == "istack";
        old_istack_index = 0
        old_istack       = File.read_lines("data/istack/istack.txt")
        old_istack_size  = old_istack.size.to_i

        total_values = [] of Int64

        old_istack_size.times do
          new_value = old_istack[old_istack_index].strip
          new_value = new_value.to_i

          total_values = total_values.push(new_value)

          old_istack_index = old_istack_index + 1
        end

        puts total_values.sum
      elsif statement == "zstack"
        File.open("data/istack/istack.txt", "w") { |f| puts "" }
      elsif statement == "ext"
        abort
      else
        puts "Error: Unrecognized statement."
      end
    end
  end
end
