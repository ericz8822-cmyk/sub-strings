def substrings(str, dictionary)
  str_arr = str.downcase.split('')
  dictionary.each_with_object(Hash.new(0)) do |word, result|
    str_arr.each_with_index do |ch, index|
      result[word] += 1 if (ch == word.split('')[0]) && (str_arr[index, word.length].join('') == word)
    end
  end
end
