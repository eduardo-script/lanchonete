require_relative "../lib/cliente"

class ClienteView
  def initialize(repository)
    @repository = repository
  end

  def menu_cliente
    puts "1 - Listar Clientes | 2 - Adicionar Cliente"
    print "Opção: "
    opcao = gets.chomp.to_i

    case opcao
    when 1
      if @repository.listar.empty?
        puts "Nenhum cliente cadastrado."
      else
        @repository.listar.each_with_index do |cliente, index|
          puts "#{index} - Nome: #{cliente.nome} | CPF: #{cliente.cpf}"
        end
      end
    when 2
      print "Nome do Cliente: "
      nome = gets.chomp
      print "CPF do Cliente: "
      cpf = gets.chomp

      @repository.add(Cliente.new(cpf, nome))
      puts "Cliente cadastrado com sucesso!"
    else
      puts "Ops! Opção inválida"
    end
  end
end
            