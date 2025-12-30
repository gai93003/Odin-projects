odds_n_ends = [:weeward, 42, "Trady Blix", 3, true, 19, 12.345]

# Add your code below!

=begin
  ints  = odds_n_ends.select { |item| item.is_a? Integer }
=end


ints = odds_n_ends.select do |item|
  item.is_a? Integer
end

puts ints