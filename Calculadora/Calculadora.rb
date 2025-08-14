
class Calculadora
  def initialize(num, num2)
        @num = num
        @num2 = num2
  end
  def opciones(val)
    case val
    when 0
      #suma
      sum = @num + @num2 
      puts "La suma es: #{sum}"
    when 1
      #resta
      sum = @num - @num2 
      puts "La resta es: #{sum}"    
    when 2
      sum = @num * @num2 
      puts "La resta es: #{sum}"
    when 3
      #divicion
      sum = @num - @num2 
      puts "La resta es: #{sum}"
    end
  end

end
