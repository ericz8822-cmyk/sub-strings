def substrings(str, dictionary)
    str_arr = str.downcase.split('')
    dictionary.reduce(Hash.new(0)) do |result, word|
        str_arr.each_with_index do |ch, index|
            if (ch == word.split('')[0]) 
                if (str_arr[index, word.length].join('') == word)
                    result[word] += 1
                end
            end
        end    
        result
    end
end