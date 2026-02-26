# lib/sub_strings.rb
# Like a 5-year-old:
# - We have a big sentence (the soup)
# - We have small words in a dictionary (the ingredients)
# - We count how many times each ingredient appears in the soup

def sub_strings(text, dictionary)
  text_down = text.downcase
  result = Hash.new(0)

  dictionary.each do |word|
    word_down = word.downcase
    count = text_down.scan(word_down).length
    result[word] = count if count > 0
  end

  result
end