require_relative "lib/util"
require_relative "views/produto_view"
require_relative "views/cliente_view" 
require_relative "repositorios/produto_repositorio"
require_relative "repositorios/cliente_repositorio"

tela = Util.new
produto_repo = ProdutoRepositorio.new
cliente_repo = ClienteRepositorio.new 
executando = true

while executando
  tela.gerar_titulo "Sistema de Lanchonete"
  puts "1 - Produto | 2 - Cliente | 3 - Pedidos | 0 - Sair"
  puts ""
  print "Selecione uma opção: "
  opcao = gets.chomp.to_i

  case opcao
  when 0
    puts "Sair do sistema"
    executando = false
  when 1
    tela.gerar_titulo "SL - PRODUTO"
    produto_view = ProdutoView.new(produto_repo)
    produto_view.menu_produto
  when 2
  
    tela.gerar_titulo "SL - CLIENTE"
    cliente_view = ClienteView.new(cliente_repo)
    cliente_view.menu_cliente
  when 3
    puts "Janela de Pedido"
  else
    puts "Ops! Opção inválida"
  end
end




