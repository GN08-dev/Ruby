class Access 
  @@opciones = ["retiro", "ingresar dinero","transferencia", "salir"]
  @@nombre = "chanchito feliz "
  @@Ahorro = 1354.55
  @@password = 1234
  def Auth
     #intentos
    var = 0
    while var < 3 
      print "Dijita tu password: "
      pass = gets.chomp
      constrasena = Integer(pass)
      if(@@password == constrasena)
        return opciones()
      else
        var = var + 1
      puts "Incorrecto vuelve a intentar"
      end
    end
    return "has echo muchos intentos"
  end

  def opciones
    puts "Bienvenido #{@@nombre} , tienes un ahorro de #{@@Ahorro} \n Que desear realizar ? \n0.retiro 1.ingresar dinero 2.transferencia 3.salir "
    loop do
      print "dijita la opcion: "
      input = gets.chomp
      begin
        opcion = Integer(input)
        case opcion
        when 0
          #retiro
          return retiros
        when 1
          #ingresar dinero
          puts "seleccionaste #{@@opciones[opcion]}"
        when 2
          #Transferencias
          return transferencia
        when 3
          # salir
          puts "Hasta luego!!"
          break
        else
          puts "Error al seleccionar la opcion"
        end
      rescue ArgumentError
        puts "Error en la seleccion"
      end
    end
  end

  #metodo para retiros
  def retiros
    #iniciar el retiro checando si tiene dinero suficiente
    puts "Cuanto deseas retirar ?"
    puts "Ahorro #{@@Ahorro}"

    loop do
      print "Dijita el monto: "
      input = gets.chomp
      begin
        monto = Float(input)
        if (monto <= 0)
          puts "No puedes retirar"
        elsif(monto > @@Ahorro)
          puts "No puedes retirar esta cantidad ya que tu saldo es de #{@@Ahorro}"
        else
          @@Ahorro -= monto
          puts "Retiro con exito!!"
          #otro loop 
          return terminacion
        end
      rescue  ArgumentError
        puts "Error en la seleccion"
      end
    end
  end

  # metodo de transferencia bancaria 
  def transferencia
    puts "Dijite el numero de cuenta que desea transferrir"
    loop do 
      print "Cuenta: "
      input = gets.chomp
      begin
        if input.length < 0
          puts "Dijite la tarjeta"
        elsif input.length >16
          puts "Numero de cuenta incorrecto"
        else 
          puts "Cuanto deseas transferrir ? Ahorro #{@@Ahorro}"
          loop do
            print "Dijita el monto: "
            monto = gets.chomp
            begin
              dinero = Integer(monto)
              if dinero <0 
                puts "No puedes hacer transferencias menores a 0"
              elsif dinero > @@Ahorro
                puts "Fondos insuficuentes"
              else 
                @@Ahorro -= dinero
                puts "Transferencia exitosa"
                return terminacion
              end
            end
            rescue ArgumentError
              puts "Error en la seleccion"
          end
        #final del condicionale 
        end
      end
      rescue ArgumentError
        puts "Error en la trasaccion intentelo de nuevo"
    end
  end

  def terminacion 
    puts "Deseas realizar otra accion ? "
    print "'si' para regresar a opciones y 'no' para salir: "
    loop do
             response = gets.chomp.strip.downcase
              case response
              when "si"
                return opciones
              when "no"
                return "Hasta luego!!"
              else
               puts "Respuesta invalida"
              end
          end
  end
end

