require_relative "Client"
class Main 
  def main
    #peticion de claves de acceso
    auth = Access.new()
    puts auth.Auth
    
  end
end

iniciar = Main.new()
iniciar.main