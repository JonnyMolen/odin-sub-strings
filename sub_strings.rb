# Lowercase the input text so "Howdy" can match "how."
# Create an empty hash outside the loop
# Loop through each dictionary word.
# Inside the loop, count how many times that word appears in the whole text. Don't split it; search the full string.
# If the count is more than 0, add it to the hash with the word as the key and the count as the value ("how" => 2). If it's 0, do nothing.
# After the loop, return the hash.

#create dictionary array
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

#take in text and dictionary
def substrings(word, dictionary)
  #sets word to lowercase
  new_word = word.downcase

  #creates an empty hash
  word_hash = {
  }

  #loop through each dictionary word
  dictionary.each { |dict_word| 

    #count how many times the word appears 
    count = new_word.scan(dict_word).length

    #check if count is > 0
    if count > 0
      word_hash[dict_word] = count
    end
  }

  #return hash
  return word_hash
end

#test case
#puts substrings("Below", dictionary)
puts substrings("Howdy partner, sit down! How's it going?", dictionary)