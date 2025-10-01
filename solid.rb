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
  def auth_sms(code)
    raise NotImplementedError, "PaymentProcessor is abstract"
  end
  def pay(order)
    raise NotImplementedError, "PaymentProcessor is abstract"
  end
end

class CreditPaymentProcessor < PaymentProcessor
  def initialize(security_code)
    @security_code = security_code
  end

  def auth_sms(code)
    raise NotImplementedError, "Credit payments do not use SMS auth"
  end

  def pay(order)
    puts "Processing credit payment type"
    puts "Verifying security code #{@security_code}"
    order.mark_paid
  end
end
class DebitPaymentProcessor < PaymentProcessor
  def initialize(security_code)
    @security_code = security_code
    @verified = false
  end

  def auth_sms(code)
    @verified = true
  end

  def pay(order)
    if @verified
      puts "Processing debit payment type"
      puts "Verifying security code #{@security_code}"
      order.mark_paid
    end
  end
end
class PaypalPaymentProcessor < PaymentProcessor
  def initialize(email_address)
    @email_address = email_address
    @verified = false
  end

  def auth_sms(code)
    @verified = true
  end

  def pay(order)
    if @verified
      puts "Processing paypal payment type"
      puts "Verifying email address #{@email_address}"
      order.mark_paid
    end
  end
end


order = Order.new
order.add_item("Computer", 1, 750)
order.add_item("Mouse", 1, 25)

puts "Total: $#{order.total_price}"
processor = PaypalPaymentProcessor.new("gary@email.com")
processor.auth_sms("384567")
processor.pay(order)
puts order.status
