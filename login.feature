# language: pt

Funcionalidade: Login na plataforma
  Como cliente da EBAC-SHOP
  Quero fazer o login (autenticação) na plataforma
  Para visualizar meus pedidos

  Contexto:
    Dado que estou na página "Minha Conta" da EBAC-SHOP

  Cenário: Login realizado com sucesso ao inserir dados válidos
    Quando eu preencho o campo "Username or email address" com "cliente@ebac.com", o campo "Password" com "SenhaValida123" e clico no botão "LOGIN"
    Então devo ser direcionado para a tela de checkout

  Esquema do Cenário: Tentativa de login com um dos campos inválidos exibe mensagem de alerta
    Quando eu preencho o campo "Username or email address" com <usuario>, o campo "Password" com <senha> e clico no botão "LOGIN"
    Então devo visualizar a mensagem de alerta "Usuário ou senha inválidos" e não devo ser direcionado para a tela de checkout

    Exemplos:
      | usuario           | senha           |
      | usuario_invalido  | SenhaValida123  |
      | cliente@ebac.com  | senhaErrada     |
      | usuario_invalido  | senhaErrada     |
