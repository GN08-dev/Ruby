require_relative 'Calculadora.rb'
opcion = nil #asignacion de opcion
loop do
  puts "Elige una opcion para realizar una operacion de dos datos"
  puts "0. suma   1. resta  2.multiplicacion  3.divicion"
  print "opcion: "
  input = gets.chomp
  begin
    opcion = Integer(input)
    break if(0..3).include?(opcion)
    puts "Fuera de rango de opcion"
  rescue ArgumentError
      puts "Valor invalido"
  end
end

#val
valores = []
2.times do |i|
  loop do
    print "Ingresa el primer numero #{i+1}: "
    input = gets.chomp
    begin
      valores << Float(input) # agregar elementos o variables al estring con <<
      break
    rescue ArgumentError
      puts "Valor invalido no es un entero"
    end 
  end
end

#creacion de objeto 
calc = Calculadora.new(valores[0],valores[1])
calc.opciones(opcion)

