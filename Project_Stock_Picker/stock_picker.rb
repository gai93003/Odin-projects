=begin
Implement a method #stock_picker that takes in an array of stock prices, one for each hypothetical day. It should return a pair of days representing the best day to buy and the best day to sell. Days start at 0.

  > stock_picker([17,3,6,9,15,8,6,1,10])
  => [1,4]  # for a profit of $15 - $3 == $1

=end

def stock_picker(stock_prices)
  min_price = stock_prices[0]
  min_day = 0

  max_profit = 0
  best_days = [0, 0]

  stock_prices.each_with_index { |price, day|
    if price < min_price
      min_price = price
      min_day = day
    end

    profit = price - min_price

    if profit > max_profit
      max_profit = profit
      best_days = [min_day, day]
    end
  }

  best_days
end

stocks = [17,3,6,9,15,8,6,1,10]
puts stock_picker(stocks)