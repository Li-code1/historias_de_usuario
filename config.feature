# language: pt

Funcionalidade: Configurar produto
  Como cliente da EBAC-SHOP
  Quero configurar meu produto de acordo com meu tamanho e gosto
  E escolher a quantidade
  Para depois inserir no carrinho

  Contexto:
    Dado que estou na página de detalhes do produto "Augusta Pullover Jacket"

  Cenário: Tentar comprar sem selecionar cor, tamanho e quantidade exibe validação obrigatória
    Dado que não selecionei cor, tamanho nem quantidade
    Quando eu clico no botão "Comprar"
    Então devo visualizar mensagens indicando que os campos "Tamanho", "Cor" e "Quantidade" são obrigatórios
    E o produto não deve ser inserido no carrinho

  Cenário: Selecionar cor, tamanho e quantidade permite inserir o produto no carrinho
    Quando eu seleciono o tamanho "M"
    E eu seleciono a cor "Orange"
    E eu defino a quantidade como "2"
    E eu clico no botão "Comprar"
    Então o produto deve ser inserido no carrinho com tamanho "M", cor "Orange" e quantidade "2"

  Esquema do Cenário: Limite máximo de 10 produtos por venda
    Dado que selecionei o tamanho "M" e a cor "Orange"
    Quando eu defino a quantidade como "<quantidade>"
    E eu clico no botão "Comprar"
    Então o resultado esperado deve ser "<resultado>"

    Exemplos:
      | quantidade | resultado                                               |
      | 1          | produto inserido no carrinho                            |
      | 10         | produto inserido no carrinho                            |
      | 11         | mensagem de limite de 10 produtos por venda excedido    |
      | 15         | mensagem de limite de 10 produtos por venda excedido    |

  Cenário: Clicar em "Limpar" restaura o estado original das seleções
    Dado que selecionei o tamanho "L", a cor "Blue" e a quantidade "5"
    Quando eu clico no link "Limpar"
    Então as seleções de tamanho, cor e quantidade devem retornar ao estado original
    E nenhuma opção de tamanho ou cor deve permanecer selecionada
