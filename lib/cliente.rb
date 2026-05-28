class Cliente

  attr_reader :cpf, :nome

  def initialize(cpf, nome)
    @cpf = cpf
    @nome  = nome
  end

end
