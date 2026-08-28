# language: pt

Funcionalidade: Tela de cadastro - Checkout
  Como cliente da EBAC-SHOP
  Quero fazer concluir meu cadastro
  Para finalizar minha compra

  Contexto:
    Dado que estou na página de checkout com produtos no carrinho

  Cenário: Concluir cadastro com todos os dados obrigatórios preenchidos corretamente
    Quando eu preencho todos os campos obrigatórios do formulário de faturamento com dados válidos
    E eu clico no botão "FINALIZAR COMPRA"
    Então meu cadastro deve ser concluído com sucesso
    E minha compra deve ser finalizada

  Esquema do Cenário: Validação do formato do campo "Endereço de e-mail"
    Dado que preenchi todos os campos obrigatórios do formulário de faturamento com dados válidos, exceto o e-mail
    Quando eu preencho o campo "Endereço de e-mail" com "<email>"
    E eu clico no botão "FINALIZAR COMPRA"
    Então o resultado esperado deve ser "<resultado>"

    Exemplos:
      | email               | resultado                                          |
      | cliente@ebac.com    | cadastro concluído com sucesso                     |
      | cliente@ebac        | mensagem de erro de formato de e-mail inválido     |
      | cliente.com         | mensagem de erro de formato de e-mail inválido     |
      | cliente@@ebac.com   | mensagem de erro de formato de e-mail inválido     |

  Esquema do Cenário: Tentativa de cadastro com campo obrigatório vazio
    Dado que preenchi todos os campos obrigatórios do formulário de faturamento com dados válidos, exceto o campo "<campo>"
    Quando eu deixo o campo "<campo>" vazio
    E eu clico no botão "FINALIZAR COMPRA"
    Então devo visualizar uma mensagem de alerta informando que o campo "<campo>" é obrigatório
    E meu cadastro não deve ser concluído

    Exemplos:
      | campo               |
      | Nome                |
      | Sobrenome           |
      | País                |
      | Endereço            |
      | Cidade              |
      | CEP                 |
      | Telefone            |
      | Endereço de e-mail  |
