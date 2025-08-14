require_relative "calcular.rb"

class Main
  @@parciales = nil
  @@calificaciones = []
  def iniciar
    loop do
      print "dijita cuantos parciales son: "
      resp = gets.chomp
      begin
        @@parciales = Integer(resp)
        break 
      rescue ArgumentError
          puts "valor invalido"
      end
    end
  
    #guardar valores 
    @@parciales.times do |i|
      loop do
        print "Dijita la primera calificacion #{i+1}: "
        input = gets.chomp
        begin
          @@calificaciones << Float(input)
          break
        rescue ArgumentError
          puts "Valor invalido"
        end
      end
    end

    calificacion = Calificaciones.new(@@parciales)
    calificacion.calcularCalificacion(*@@calificaciones)
  end
end


main = Main.new()

puts main.iniciar