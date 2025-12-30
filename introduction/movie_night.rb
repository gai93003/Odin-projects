movies = Hash.new

movies[:game_of_thrones] = 4

loop do
  puts "\n=== Movie Database ==="
  puts "What do you want to do? (add/update/display/delete/exit): "
  choice = gets.chomp.downcase

  case choice
    when "add"
      puts "Enter a movie title "
      title = gets.chomp
      puts "Enter the ratings for the movie #{title} "
      rating = gets.chomp

      if movies[title.to_sym] == nil
        movies[title.to_sym] = rating.to_i
        puts "Movie '#{title}' added successfully!"
      else
        puts "Movie already exists in the storage"
      end
    when "update"
      puts "Enter the title of the movie you want to update "
      title = gets.chomp

      if movies[title.to_sym] == nil
        puts "There is no such movie in our database"
      else 
        puts "Enter the rating for the movie #{title}"
        rating = gets.chomp
        movies[title.to_sym] = rating.to_i
        puts "Movie '#{title}' updated successfully!"
      end
    when "display"
      if movies.empty?
        puts "No movies in the database"
      else
        puts "\nCurrent movies:"
        movies.each { |movie, rating| puts "  #{movie}: #{rating}"}
      end
    when "delete"
      puts "Enter the movie title that you want to delete"
      title = gets.chomp

      if movies[title.to_sym] == nil
        puts "Movie #{title} does not exist"
      else 
        movies.delete(title.to_sym)
        puts "Movie '#{title}' deleted successfully!"
      end
    when "exit"
      puts "Goodbye!"
      break
    else 
      puts "Error! Please choose: add, update, display, delete, or exit"
  end
end
