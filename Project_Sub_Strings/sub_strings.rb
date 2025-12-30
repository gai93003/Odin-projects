=begin
Implement a method #substrings that takes a word as the first argument and then an array of valid substrings (your dictionary) as the second argument. It should return a hash listing each substring (case insensitive) that was found in the original string and how many times it was found.

  > dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
  => ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
  > substrings("below", dictionary)
  => { "below" => 1, "low" => 1 }

=end

def substrings(word, arr)
  container = Hash.new(0)
  new_word  = word.downcase

  arr.each { |item|
    item = item.downcase
    count = new_word.scan(item).length

    container[item] = count if count > 0
  }
  
  container

end


dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

words = "below"

word2 = "Howdy partner, sit down! How's it going?"

puts substrings(words, dictionary)
puts substrings(word2, dictionary)

