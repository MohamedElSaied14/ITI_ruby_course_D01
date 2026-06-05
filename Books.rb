class Book
  attr_accessor :title, :author, :isbn, :count
  def initialize(title, author, isbn, count = 1)
    @title = title
    @author = author
    @isbn = isbn
    @count = count
  end
end

class Inventory
  FILE_NAME = "books.txt"
  def initialize
    @books = []
    load_books
  end

  # will get from file and put in books array
  def load_books 
    return unless File.exist?(FILE_NAME)
    File.readlines(FILE_NAME).each do |line|
      title, author, isbn, count = line.strip.split(",")
      next unless title && author && isbn && count
      @books << Book.new(title, author, isbn, count.to_i)
    end
  end

  # save books to file
  def save_books
    File.open(FILE_NAME, "w") do |file|
      @books.each do |book|
        file.puts "#{book.title},#{book.author},#{book.isbn},#{book.count}"
      end
    end
  end

  def add_book
    puts "Enter title:"
    title = gets.strip
    puts "Enter author:"
    author = gets.strip
    puts "Enter ISBN:"
    isbn = gets.strip

    if title.empty? || author.empty? || isbn.empty?
      puts "Invalid input! Fields cannot be empty."
      return
    end

    existing = @books.find { |b| b.isbn == isbn }
    if existing
      existing.count += 1
      existing.title = title
      existing.author = author
      puts "Book already exists,updated successfully."
    else
      @books << Book.new(title, author, isbn, 1)
      puts "Book added successfully."
    end
    save_books
  end
  def list_books
    if @books.empty?
      puts "No books found."
      return
    end
    show(@books)
  end

  def remove_book
    puts "Enter ISBN:"
    isbn = gets.strip
    book = @books.find { |b| b.isbn == isbn }
    if book
      @books.delete(book)
      save_books
      puts "Book removed successfully."
    else
      puts "Book not found."
    end
  end
  def search_title
    puts "Enter title:"
    t = gets.strip.downcase
    result = @books.select { |b| b.title.downcase.include?(t) }
    show(result)
  end

  def search_author
    puts "Enter author:"
    a = gets.strip.downcase
    result = @books.select { |b| b.author.downcase.include?(a) }
    show(result)
  end

  def search_isbn
    puts "Enter ISBN:"
    i = gets.strip
    result = @books.select { |b| b.isbn == i }
    show(result)
  end

  def sort_books
    @books.sort_by! { |b| b.isbn.to_i }
    puts "Books sorted by ISBN."
    list_books
  end
  def show(list)
    if list.empty?
      puts "No books found."
      return
    end
    puts "\n===== RESULTS ====="
    list.each do |book|
      puts "Title : #{book.title}"
      puts "Author: #{book.author}"
      puts "ISBN  : #{book.isbn}"
      puts "Count : #{book.count}"
      puts "----------------------"
    end
  end
end

inventory = Inventory.new

loop do
  puts "\n===== MENU ====="
  puts "1. Add Book"
  puts "2. List Books"
  puts "3. Remove Book"
  puts "4. Search by Title"
  puts "5. Search by Author"
  puts "6. Search by ISBN"
  puts "7. Sort Books"
  puts "8. Exit"
  print "Choose: "

  choice = gets.strip

  case choice
  when "1"
    inventory.add_book
  when "2"
    inventory.list_books
  when "3"
    inventory.remove_book
  when "4"
    inventory.search_title
  when "5"
    inventory.search_author
  when "6"
    inventory.search_isbn
  when "7"
    inventory.sort_books
  when "8"
    puts "Goodbye!"
    break
  else
    puts "Invalid choice"
  end
end