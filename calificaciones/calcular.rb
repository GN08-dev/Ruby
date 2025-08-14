class Calificaciones
  def initialize(parciales)
    @parciales = parciales
  end

  def calcularCalificacion(*arg)
    puts "La cantidad de parciales son #{@parciales} y la cantidad de argumentos son #{arg}"
    sum = arg.sum
    puts "suma con sum : #{sum}"
    sumrd = arg.reduce(0){|total, n| total + n }
    puts "suma con reduce: #{sumrd}"
    rest = sum / @parciales
    puts "tu calificacion es: #{rest}"
  end
end