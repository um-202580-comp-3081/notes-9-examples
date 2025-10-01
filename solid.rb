class Order
  attr_reader :status

  def initialize
    @items = []
    @status = 'open'
  end

  def add_item(name, quantity, price)
    @items << { name: name, quantity: quantity, price: price }
  end

  def total_price
    @items.reduce(0) { |sum, item| sum + item[:quantity] * item[:price] }
  end

  def mark_paid
    @status = 'paid'
  end
end

class PaymentProcessor
  def pay(order, payment_type, security_code)
    if payment_type == "debit"
      puts "Processing debit payment type"
      puts "Verifying security code #{security_code}"
      order.mark_paid
    elsif payment_type == "credit"
      puts "Processing credit payment type"
      puts "Verifying security code #{security_code}"
      order.mark_paid
    else
      raise ArgumentError, "Unknown payment type #{payment_type}"
    end
  end
end

order = Order.new
order.add_item("Computer", 1, 750)
order.add_item("Mouse", 1, 25)

puts "Total: $#{order.total_price}"
PaymentProcessor.new.pay(order, "debit", "734")
puts order.status
