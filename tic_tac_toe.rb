require 'colorize'

module Tic_Tac_Toe
  WIN = [[1, 2, 3], [4, 5, 6], [7, 8, 9], [1, 4, 7], [2, 5, 8], [3, 6, 9], [1, 5, 9], [3, 5, 7]]

  class Game
    def initialize(player1_class, player2_class)
      @board = Array.new(10)

      @current_player_id = 0
      @players = [player1_class.new(self, "X".colorize(:blue)), player2_class.new(self, "O".colorize(:red))]
      puts "#{current_player} goes first."
    end
    attr_accessor :board, :current_player_id

    def play
      loop do
        place_marker(current_player)

        if player_winner?(current_player)
          puts "#{current_player} wins!"
          print_board
          return
        elsif board_full?
          puts "It's a draw."
          print_board
          return
        end

        switch_players!
      end
    end

    def position_open
      (1..9).select { |position| @board[position].nil?}
    end

    def place_marker(player)
      position = player.select_position!
      puts "#{player} selects #{player.marker} position #{position}"
      @board[position] = player.marker
    end

    def player_winner?(player)
      WIN.any? do |win|
        win.all? { |position| @board[position] == player.marker}
      end
    end

    def board_full?
      position_open.empty?
    end

    def other_player_id
      1 - @current_player_id
    end

    def switch_players!
      @current_player_id = other_player_id
    end

    def current_player
      @players[current_player_id]
    end

    def opponent
      @players[other_player_id]
    end

    def turn_num
      10 - position_open.size
    end

    def print_board
      puts " #{board[1]} | #{board[2]} | #{board[3]} "
      puts "---+---+---"
      puts " #{board[4]} | #{board[5]} | #{board[6]} "
      puts "---+---+---"
      puts " #{board[7]} | #{board[8]} | #{board[9]} "
    end
  end

  class Player
    def initialize(game, marker)
      @game = game
      @marker = marker
    end
    attr_reader :marker
  end

  class HumanPlayer1 < Player
    def select_position!
      @game.print_board
      loop do 
        print "Select your #{marker} position: "
        selection = gets.to_i
        return selection if @game.position_open.include?(selection)
        puts "Position #{selection} is not available. Try again."
      end
    end

    def to_s
      "Player 1"
    end
  end

  class HumanPlayer2 < Player
    def select_position!
      @game.print_board
      loop do 
        print "Select your #{marker} position: "
        selection = gets.to_i
        return selection if @game.position_open.include?(selection)
        puts "Position #{selection} is not available. Try again."
      end
    end

    def to_s
      "Player 2"
    end
  end
end

include Tic_Tac_Toe

human_players = [HumanPlayer1, HumanPlayer2].shuffle
Game.new(*human_players).play