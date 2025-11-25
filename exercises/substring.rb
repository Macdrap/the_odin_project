def substring(word,array)
  hash = {}
  word = word.downcase.gsub(/[^a-z ]/,'').split(' ')
  array.each do |item|
    matching_word_count = word.grep(/#{item}/).length
    matching_word_count > 0 ? hash[item] = matching_word_count : next
  end
  hash
end

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
p substring("Howdy partner, sit down! How's it going?", dictionary)