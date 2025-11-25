def stock_picker(stock_prices)
  min_price = stock_prices[0]
  max_profit = 0
  days_to_buy_sell = []

  stock_prices.each_with_index do |price,index|
    profit = price - min_price
    if profit > max_profit
      max_profit = profit
      days_to_buy_sell[0] = stock_prices.index(min_price)
      days_to_buy_sell[1] = index
    end
    min_price = price if price < min_price
  end
  days_to_buy_sell
end