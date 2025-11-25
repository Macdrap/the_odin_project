def caesar_cipher(string, shift)
  new_string = ""
  string.each_char do |char|
    unless char.downcase.match?(/[a-z]/)
      new_string += char
      next
      end
    base = char == char.downcase ? 'a'.ord : 'A'.ord
    shifted = ((char.ord-base+shift)%26)+base
    new_string += shifted.chr
  end
  new_string
end

p caesar_cipher('What a string!',5)