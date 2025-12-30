def double(n)
  puts "We are still in the method"
  yield(n)
  puts "We're back to the method"
end


double(5) {|n| puts n * 2}