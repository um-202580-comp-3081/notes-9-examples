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
  def pay(order, security_code)
    raise NotImplementedError, "PaymentProcessor is abstract"
  end
end

class CreditPaymentProcessor < PaymentProcessor
  def pay(order, security_code)
    puts "Processing credit payment type"
    puts "Verifying security code #{security_code}"
    order.mark_paid
  end
end
class DebitPaymentProcessor < PaymentProcessor
  def pay(order, security_code)
    puts "Processing debit payment type"
    puts "Verifying security code #{security_code}"
    order.mark_paid
  end
end
class PaypalPaymentProcessor < PaymentProcessor
  def pay(order, security_code)
    puts "Processing paypal payment type"
    puts "Verifying security code #{security_code}"
    order.mark_paid
  end
end


order = Order.new
order.add_item("Computer", 1, 750)
order.add_item("Mouse", 1, 25)

puts "Total: $#{order.total_price}"
processor = PaypalPaymentProcessor.new
processor.pay(order, "734")
puts order.status
