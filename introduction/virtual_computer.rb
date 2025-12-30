class Computer
  @@users = {}
  def initialize(username, password)
    @username = username
    @password = password
    @files = {}
    @@users[username] = password
  end

  def create(filename)
    time = Time.now
    @files[filename] = time

    puts "A new file was created #{@files}"

  end

  def Computer.get_users
    return @@users
  end
end

my_computer = Computer.new("Deng", "dehehehehe")


puts my_computer.get_users

