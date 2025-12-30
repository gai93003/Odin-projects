=begin

=> Things to know about Caesar Cipher or Shift Cipher

In cryptography, a Caesar cipher, also known as Caesar’s cipher, the shift cipher, Caesar’s code or Caesar shift, is one of the simplest and most widely known encryption techniques. It is a type of substitution cipher in which each letter in the plaintext is replaced by a letter some fixed number of positions down the alphabet. For example, with a left shift of 3, D would be replaced by A, E would become B, and so on. The method is named after Julius Caesar, who used it in his private correspondence.

=end

# Assignment

# 1. Implement a Caesar cipher that takes in a string and the shift factor and then outputs the modified string using a right shift;

#     > caeser_cipher("What a string!", 5)
#     => "Bmfy f xymnsl!"

# Tips

# You will need to remember how to convert a string into a number
# Don't forget to wrap from "z" to "a"
# Don't forget to keep the same case
# The Wikipedia quote above discusses a Caesar cipher using a left shift


#When a user enters a string with an integer as a key
#The func should transform each letter of the string into its corresponding letter key times ahead 
#If a letter is uppercase, it should also be transformed into uppercase and vice-versa

$lower_case = ['a', 'b', 'c', 'd', 'e', 'f' ,'g', 'h', 'i', 'j', 'k', 'l', 'm', 'n', 'o', 'p', 'q', 'r', 's', 't', 'u', 'v', 'w', 'x', 'y', 'z']

$upper_case = ['A', 'B', 'C', 'D', 'E', 'F', 'G', 'H', 'I', 'J', 'K', 'L', 'M', 'N', 'O', 'P', 'Q', 'R', 'S', 'T', 'U', 'V', 'W', 'X', 'Y', 'Z']

# puts $upper_case["A"]

def is_lower?(letter)
  letter == letter.upcase
end

# puts is_lower?("h")

def caeser_cipher_encrypt(str, key)
  new_str = str.split('')

  result = ''


  new_str.each {|letter| 
    # index = nil
    if !$upper_case.include?(letter) && !$lower_case.include?(letter)
      result << letter
    elsif letter == letter.upcase
      index = $upper_case.find_index(letter)
      result << $upper_case[(index + key) % $upper_case.length]
    elsif letter == letter.downcase
      index = $lower_case.find_index(letter)
      result << $lower_case[(index + key) % $lower_case.length]
    end
}
  
  puts result
end  

def caeser_cipher_decrypt(str, key)
  new_str = str.split('')

  result = ''


  new_str.each {|letter| 
    # index = nil
    if !$upper_case.include?(letter) && !$lower_case.include?(letter)
      result << letter
    elsif letter == letter.upcase
      index = $upper_case.find_index(letter)
      result << $upper_case[(index - key) % $upper_case.length]
    elsif letter == letter.downcase
      index = $lower_case.find_index(letter)
      result << $lower_case[(index - key) % $lower_case.length]
    end
}
  
  puts result
end


caeser_cipher_encrypt("What a string!", 5)
caeser_cipher_decrypt("Bmfy f xywnsl!", 5)
