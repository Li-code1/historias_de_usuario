# EBAC-SHOP — Cenários Gherkin (BDD)

Conversão dos critérios de aceitação de 3 histórias de usuário do projeto **EBAC-SHOP** em cenários **Gherkin**, escritos em arquivos `.feature` reutilizáveis para automação de testes (Cucumber/Behave/SpecFlow) ou como documentação viva de comportamento do sistema.

## 📋 Sobre o projeto

Este repositório contém a tradução de histórias de usuário, já definidas em linguagem natural, com seus respectivos critérios de aceitação, para o formato **Given/When/Then** (Dado/Quando/Então), seguindo a técnica de **BDD (Behavior Driven Development)**.

Cada funcionalidade do sistema foi mapeada em um arquivo `.feature` independente, contendo:

- Título da funcionalidade;
- Narrativa da história de usuário (**Como / Quero / Para**);
- Contexto comum aos cenários, quando aplicável;
- Cenários cobrindo fluxos principais e alternativos;
- Esquemas de Cenário com tabelas de Exemplos para variações de dados de entrada e saída.

## 🗂️ Estrutura do repositório

```
.
├── login.feature      # US-0002 — Login na plataforma
├── config.feature     # US-0001 — Configurar produto
├── checkout.feature   # US-0003 — Tela de cadastro / Checkout
└── README.md
```

## 🧾 Histórias de usuário e critérios cobertos

### `login.feature` — Login na plataforma
**Como** cliente da EBAC-SHOP, **quero** fazer login (autenticação) na plataforma **para** visualizar meus pedidos.

| Critério de aceitação | Cenário correspondente |
|---|---|
| Dados válidos → redireciona para checkout | Login realizado com sucesso |
| Campo inválido → mensagem "Usuário ou senha inválidos" | Esquema do Cenário com 3 combinações de credenciais inválidas |

### `config.feature` — Configurar produto
**Como** cliente da EBAC-SHOP, **quero** configurar meu produto (tamanho, cor e quantidade) **para** inserir no carrinho.

| Critério de aceitação | Cenário correspondente |
|---|---|
| Cor, tamanho e quantidade são obrigatórios | Tentativa de compra sem seleção |
| Limite de 10 produtos por venda | Esquema do Cenário com quantidades 1, 10, 11 e 15 |
| Botão "Limpar" restaura o estado original | Cenário de reset das seleções |

### `checkout.feature` — Tela de cadastro / Checkout
**Como** cliente da EBAC-SHOP, **quero** concluir meu cadastro **para** finalizar minha compra.

| Critério de aceitação | Cenário correspondente |
|---|---|
| Todos os dados obrigatórios (marcados com *) devem ser preenchidos | Cadastro concluído com sucesso |
| E-mail com formato inválido → mensagem de erro | Esquema do Cenário com variações de e-mail |
| Campos vazios → mensagem de alerta | Esquema do Cenário percorrendo cada campo obrigatório |

## ▶️ Como usar

### Pré-requisitos
- [Visual Studio Code](https://code.visualstudio.com/) (ou outro editor com suporte a `.feature`)
- Extensão *Cucumber (Gherkin) Full Support* (opcional, para syntax highlighting)
- Uma ferramenta de BDD compatível com Gherkin, conforme a stack do projeto:
  - [Cucumber](https://cucumber.io/) (JavaScript/Java/Ruby)
  - [Behave](https://behave.readthedocs.io/) (Python)
  - [SpecFlow](https://specflow.org/) (.NET)

### Executando os testes
1. Clone este repositório:
   ```bash
   git clone <url-do-repositorio>
   ```
2. Instale a ferramenta de BDD escolhida e configure os *step definitions* correspondentes a cada passo `Dado`/`Quando`/`Então` descrito nos arquivos `.feature`.
3. Aponte a ferramenta para a pasta com os arquivos `.feature` e execute a suíte de testes.

> Os arquivos aqui contêm apenas os cenários (camada de especificação); a implementação dos *step definitions* deve ser feita de acordo com o framework de automação e a stack escolhida pela equipe.

## 🛠️ Convenções adotadas

- Idioma: **Português** (`# language: pt`), para manter os cenários legíveis por toda a equipe, incluindo perfis não técnicos.
- Um arquivo `.feature` por funcionalidade.
- Uso de **Esquema do Cenário + Exemplos** para cobrir variações de dados (limites numéricos, formatos de e-mail, campos obrigatórios) sem duplicar cenários.
- Passos redigidos de forma objetiva e testável, evitando ambiguidade.

## 📌 Origem

Cenários derivados das histórias de usuário **US-0001**, **US-0002** e **US-0003** do projeto EBAC-SHOP, elaboradas como parte do módulo de Qualidade de Software (EBAC).
