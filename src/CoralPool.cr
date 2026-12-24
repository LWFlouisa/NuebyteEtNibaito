###################################################################################
#                                   Coral Pool                                    #
###################################################################################
# This is for polyp and coral based mechanics where story elements are gradually  #
# revealed through the introductions of subroutines in environments based on      #
# coral ecosystems.                                                               #
###################################################################################
module CoralPool
  class BasicFunctions
    ## Specify the person traveling, amount of miles, and where they're eating and sleeping.
    def self.bedohabaxiros(a, b, c)
      "#{a} traveled #{b} miles to eat and sleep at #{c}."
    end

    ## Inquire as to the impact of ones travels.
    def self.nebedohabaxiros(a, b, c, d)
      "Traveling to #{a} that was #{b} miles to sleep and eat at #{c} was #{d}."
    end

    ## Describe what is being cooked
    def self.flambemange(a, b, c)
      "#{a} is #{b} on the #{c}."
    end

    ## Inquire as to the impact of something being cooked
    def self.neflambemange(a, b, c)
      "The impact of #{a} being #{c} on the #{c}."
    end

    ## Request a device at a specific location
    def self.tirersecour(a, b, c)
      "I want #{a} from {b} to {c}."
    end

    def self.netirersecour(a, b, c)
      "The impact of acquiring #{a} from #{b} to #{c}."
    end

    def self.bastion_de_lune(a, b, c)
      "Le bastion #{a} est geolocalise a #{b} en le lune region de #{c}."
    end

    # Elevators for retrieving traveling up a location and back down in one motion.
    def self.deux_chemix_ascenseur(a, b, c)
      "an elevator that takes #{a}, from #{b} to #{c} and back to #{b}."
    end

    def self.is_house_deceptive?(a, b)
      "That house is #{a}, is really a construct of #{b}."
    end

    def show_deception(a, b, c)
      deceptive_houses = [
        [[a, a, a],
         [a, a, b],
         [a, a, c]],

        [[b, b, a],
         [b, b, b],
         [b, b, c]],
   
        [[c, c, a],
         [c, c, b],
         [c, c, c]],
      ]

      #probability_of_endpoint = 0.33 * 0.33 * 0.33

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      d = deceptive_houses[cur_row][cur_col][cur_arr]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      e = deceptive_houses[cur_row][cur_col][cur_arr]
  
      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      cur_row = row_options.sample
      cur_col = col_options.sample
      cur_arr = arr_options.sample
  
      f = deceptive_houses[cur_row][cur_col][cur_arr]

      2.times do
        get_statistics(:first_deception,  d,
                       :second_deception, e,
                       :third_deception,  f)
   
                       dynamic_reward_allocation
      end
    end

    # Part of dream studios
    def etudie_de_yume(a, b, c, d, e, f)
      a_list = [ a.to_sym, b, 0.33 ]
      b_list = [ c.to_sym, d, 0.33 ]
      c_list = [ e.to_sym, f, 0.33 ]
  
      a_analyses = is_house_deceptive?(a_list[0], deux_chemix_ascenseur("packages", "elevator entrance", "elevator cul de sac")), a_list[1]
      b_analyses = is_house_deceptive?(b_list[0], deux_chemix_ascenseur("packages", "elevator entrance", "elevator cul de sac")), b_list[1]
      c_analyses = is_house_deceptive?(c_list[0], deux_chemix_ascenseur("packages", "elevator entrance", "elevator cul de sac")), c_list[1]

      analyses_sessions = [
        [[a_analyses, a_analyses, a_analyses],
         [a_analyses, a_analyses, b_analyses],
         [a_analyses, a_analyses, c_analyses]],

        [[b_analyses, b_analyses, a_analyses],
         [b_analyses, b_analyses, b_analyses],
         [b_analyses, b_analyses, c_analyses]],

        [[c_analyses, c_analyses, a_analyses],
         [c_analyses, c_analyses, b_analyses],
         [c_analyses, c_analyses, c_analyses]],
      ]

      row_options = [0, 1, 2]
      col_options = [0, 1, 2]
      arr_options = [0, 1, 2]
  
      2.times do
        get_statistics(a_list[0], "[ #{a_list[1]}, #{a_list[2]} ]",
                       b_list[0], "[ #{b_list[1]}, #{b_list[2]} ]",
                       c_list[0], "[ #{c_list[1]}, #{c_list[2]} ]",)
                   
                       dynamic_reward_allocation
      end
    end
  end

  class IsolatedCoral
    def self.knowledge_gaps
      a = [ "my house",         "fruit",             "escelator entrance", "second floor item drop" ]
      b = [ "friends house",    "vegetables",        "escelator entrance", "second floor item drop" ]
      c = [ "sisters house",    "shoes",             "escelator entrance", "second floor item drop" ]
      d = [ "bullys house",     "meat",              "escelator entrance", "second floor item drop" ]
      e = [ "teachers house",   "books",             "escelator entrance", "second floor item drop" ]
      f = [ "firemans house",   "hoses",             "escelator entrance", "second floor item drop" ]
      g = [ "simpsons house",   "jokebooks",         "escelator entrance", "second floor item drop" ]
      h = [ "dragons house",    "iron statues",      "escelator entrance", "second floor item drop" ]
      i = [ "hamburgers house", "condiment shelves", "escelator entrance", "second floor item drop" ]

      #puts is_house_deceptive?(a[0][0], deux_chemix_ascenseur(a[1], a[2], a[3]))
      
      analyze_sabofensu(is_house_deceptive?(a[0], deux_chemix_ascenseur(a[1], a[2], a[3])),
                        is_house_deceptive?(b[0], deux_chemix_ascenseur(b[1], b[2], b[3])),
                        is_house_deceptive?(c[0], deux_chemix_ascenseur(c[1], c[2], c[3])))
                        
      analyze_sabofensu(is_house_deceptive?(d[0], deux_chemix_ascenseur(d[1], d[2], d[3])),
                        is_house_deceptive?(e[0], deux_chemix_ascenseur(e[1], e[2], e[3])),
                        is_house_deceptive?(f[0], deux_chemix_ascenseur(f[1], f[2], f[3])))
                        
      analyze_sabofensu(is_house_deceptive?(g[0], deux_chemix_ascenseur(g[1], g[2], g[3])),
                        is_house_deceptive?(h[0], deux_chemix_ascenseur(h[1], h[2], h[3])),
                        is_house_deceptive?(i[0], deux_chemix_ascenseur(i[1], i[2], i[3])))
    end
    
    # Confirmed dreams
    def self.dream_studies
      a = [ "my house",                  "This is my house." ]
      b = [ "friends house",    "This is my friend's house." ]
      c = [ "sisters house",     "This is my sisters house." ]
      d = [ "bullys house",       "This is my bullys house." ]
      e = [ "teachers house",  "This is my teacher's house." ]
      f = [ "firemans house",   "This is a fireman's house." ]    

      etudie_de_yume(a[0], a[1],
                     b[0], b[1],
                     c[0], c[1])

      etudie_de_yume(d[0], d[1],
                     e[0], e[1],
                     f[0], f[1])
    end
    
    # Isolated "dream" studies
    def self.unknown_dreams
      etudie_de_yume("my_house",                     "This is my house.",
                     "friends_house",        "This is my friends house.",
                     "sisters_house",        "This is my sisters house.")
                     
      etudie_de_yume("my_school",                    "This is my school.",
                     "friends_school",       "This is my friends school.",
                     "sisters_school",       "This is my sisters school.")
      
      etudie_de_yume("my_church",                    "This is my church.",
                     "friends_church",       "This is my friends church.",
                     "sisters_church",       "This is my sisters church.")
      
      etudie_de_yume("my_grocery",                   "This is my grocery.",
                     "friends_grocery",      "This is my friends grocery.",
                     "sisters_grocery",      "This is my sisters grocery.")
      
      etudie_de_yume("my_garage",                    " This is my garage.",
                     "friends_garage",        "This is my friends garage.",
                     "sisters_garage",        "This is my sisters garage.")
      
      etudie_de_yume("my_neighborhood",              "This is my neighborhood.",
                     "friends_neighborhood", "This is my friends neighborhood.",
                     "sisters_neighborhood", "This is my sisters neighborhood.")
      
      etudie_de_yume("my_neighborhood",              "This is my neighborhood.",
                     "friends_neighborhood", "This is my friends neighborhood.",
                     "sisters_neighborhood", "This is my sisters neighborhood.")
      
      etudie_de_yume("my_neighborhood",              "This is my neighborhood.",
                     "friends_neighborhood", "This is my friends neighborhood.",
                     "sisters_neighborhood", "This is my sisters neighborhood.")
    end
    
    def self.show_deception
      a = [ "my house",         "fruit",             "escelator entrance", "second floor item drop" ]
      b = [ "friends house",    "vegetables",        "escelator entrance", "second floor item drop" ]
      c = [ "sisters house",    "shoes",             "escelator entrance", "second floor item drop" ]
      
      show_deception(is_house_deceptive?(a[0], deux_chemix_ascenseur(a[1], a[2], a[3])),
                     is_house_deceptive?(b[0], deux_chemix_ascenseur(a[1], b[2], b[3])),
                     is_house_deceptive?(c[0], deux_chemix_ascenseur(a[1], c[2], c[3])))
    end

    def self.suspicious_logic
      puts is_house_deceptive?("my house",      deux_chemix_ascenseur(cette("pomme", "rouge"),         "the escelator entrance", "the item drop"))
      puts is_house_deceptive?("friends house", deux_chemix_ascenseur(maisette("pomme", "vert"),       "the escelator entrance", "the item drop"))
      puts is_house_deceptive?("sisters house", deux_chemix_ascenseur(sinon("pomme", "rouge", "vert"), "the escelator entrance", "the item drop"))
    end
    
    def self.ternary_polypation
      ai_information_status = $ai_information_status
    
      ## Standard
      current_information_state = sorewa_float(ai_information_status < 0.1250 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)
      end

      current_information_state = shikashiwa_float(current_information_state, ai_information_status > 0.9 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)      
      end

      current_information_state = matawa_float(current_information_state, ai_information_status > 0.9 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)
      end
      
      ## Hanten-Ronri
      current_information_state = nisorewa_float(ai_information_status < 0.1250 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)
      end

      current_information_state = nishikashiwa_float(current_information_state, ai_information_status > 0.9 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)
      end

      current_information_state = nimatawa_float(current_information_state, ai_information_status > 0.9 ) do
        2.times do
          get_statistics(:distribute_polyps,       "A singular polyp has colonized a rock in an underground swimming pool.";
                         :birth_of_medusa,   "The polyp grows into a bell, propelling itself through the underground lake.",
                         :bud_spreading,                             "The medusa spreads its buds before its final demise.")
                         
                         dynamic_reward_allocation
        end
        
        thresholding($current_probability, 12, 12)
      end
    end
  end
  
  class OvertPolyps
    def self.knowledge_gap
      puts "\nKNOWLEFGE GAPS"
      CoralPool::IsolatedCoral.knowledge_gaps
    end

    def self.dream_studies
      puts "\nDREAM STUDIES"
      CoralPool::IsolatedCoral.dream_studies
    end
    
    def self.unknown_dreams
      puts "\nUNKNOWN DREAMS"
      CoralPool::IsolatedCoral.unknown_dreams
    end
    
    def self.show_deception
      puts "\nSHOW DECEPTION"
      CoralPool::IsolatedCoral.show_deception
    end

    def self.suspicious_logic
      puts "\nSUSPICIOUS LOGIC"
      CoralPool::IsolatedCoral.suspicious_logic
    end
  
    def self.polyp_reefs
      puts "\nPOLYPING REEFS"
      CoralPool::IsolatedCoral.ternary_polypation
    end
    
    def self.vent_de_corail
      print "What aspect of coral to analyze? << "; analyze = gets.chomp
      
      if    analyze ==   "knowledge gaps"; CoralPool::OvertPolyps.knowledge_gap
      elsif analyze ==    "dream studies"; CoralPool::OvertPolyps.dream_studies
      elsif analyze ==  "show deceptions"; CoralPool::OvertPolyps.unknown_dreams
      elsif analyze == "suspicious logic"; CoralPool::OvertPolyps.show_deception
      elsif analyze ==      "polyp reefs"; CoralPool::OvertPolyps.suspicious_logic
    end
  end
end
