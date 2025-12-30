my_array = ["raindrops", :kettles, "whiskers", :mittens, :packages]

# add your code below!

symbol_filter = lambda { |item| item.is_a? Symbol }

symbols = my_array.select(&symbol_filter)

puts symbols