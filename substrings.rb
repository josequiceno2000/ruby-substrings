def substrings(phrase, dictionary)
  # Sanitize phrase
  phrase = phrase.downcase
  
  # Use reduce to iterate dictionary array down to hash
  dictionary.reduce(Hash.new(0)) do |hash, word|
    occurrences = phrase.scan(word).length
    hash[word] += occurrences if occurrences > 0
    hash
  end
  
end