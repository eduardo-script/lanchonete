class ClienteRepositorio

  def initialize
    @clientes = []
  end

  def add cliente
    @clientes.push cliente  
  end

  def listar
    @clientes
  end

end