# Execução ao vivo – guia do Yuri

A apresentação tem duas partes: primeiro os slides (Filipi, Luiz Felipe e Liger) e depois a **execução ao vivo**, que o Yuri narra e roda no próprio computador. Esta pasta tem um atalho de duplo clique para cada passo, então não é preciso digitar comandos durante a gravação.

## 1. Instalação (uma vez só, de preferência dias antes)

| # | Programa | Onde baixar | Atenção |
|---|---|---|---|
| 1 | Git | git-scm.com | Opções padrão |
| 2 | PostgreSQL 17 | postgresql.org/download/windows | Na instalação, **use a senha `postgres`** para o usuário postgres. Assim nada precisa ser configurado. O pgAdmin vem junto. |
| 3 | JDK 21 (Temurin) | adoptium.net | Marque "Set JAVA_HOME" |
| 4 | Eclipse IDE for Enterprise Java and Web Developers | eclipse.org/downloads | Versão atual |
| 5 | Python 3.12 | python.org | Marque **"Add python.exe to PATH"** na primeira tela |

Depois:

1. Clonar o projeto numa pasta curta: `git clone https://github.com/devfilip1/SuperMarketDb C:\bd2\SuperMarketDb`
2. Dar duplo clique em `docs\apresentacao\execucao\instalar_python.bat` (instala Jupyter, pandas, scikit-learn e mlxtend).
3. No Eclipse: **File → Import → Maven → Existing Maven Projects** → escolher `C:\bd2\SuperMarketDb`.
4. No Eclipse, criar as configurações de execução da `CargaDados` e do `App`: botão direito no arquivo → **Run As → Run Configurations… → Arguments → VM arguments**: `--add-opens java.base/java.lang=ALL-UNNAMED`.
5. Dar duplo clique em `verificar_instalacao.bat`. Nenhuma linha deve começar com **FALTA**.
6. Se usou outra senha no PostgreSQL, abrir `config.bat` no Bloco de Notas e trocar `PGPASSWORD=postgres` pela sua senha. No Eclipse, acrescentar também `-Djavax.persistence.jdbc.password=SUA_SENHA` nos VM arguments.

**Faça um ensaio completo** seguindo a seção 3 pelo menos uma vez antes do dia.

## 2. Logo antes de gravar

1. `0_zerar_banco.bat`: cria o banco e deixa ele vazio (a `CargaDados` só roda com o banco vazio).
2. `8_abrir_notebook.bat`: abre o notebook no navegador. Deixe a janela preta aberta.
3. Deixe abertos e com a letra grande (Ctrl +): os slides, o Eclipse, o Explorador nesta pasta e o navegador com o notebook.
4. No Meet, compartilhe **a tela inteira** (Apresentar agora → Uma tela inteira) do começo ao fim.

## 3. A execução, passo a passo (~6 min)

| # | O que fazer | O que falar (resumo) |
|---|---|---|
| 1 | Eclipse: botão direito em `carga/CargaDados.java` → Run As → Java Application | “Primeiro, a carga: o Hibernate grava 2 mil cupons com mais de 10 mil itens no PostgreSQL.” |
| 2 | Eclipse: rodar `App.java`, digitar **3** e rolar até a Q1 e a C1 | “As 13 consultas rodando. A Q1 é a NamedQuery com GROUP BY e HAVING; a C1 é a Criteria com filtros dinâmicos.” |
| 3 | `3_instalar_dw.bat` | “Agora o Data Warehouse: o script cria o estrela, o floco e o ETL. No fim, a validação diz OK: OLTP, estrela e floco têm os mesmos 10.007 itens.” |
| 4 | `4_rodar_etl.bat` | “Rodando de novo, sem nada novo, entram zero linhas: é a carga incremental.” |
| 5 | `5_teste_scd2.bat` | “O SCD tipo 2: a cliente mudou de João Pessoa para Recife. A versão antiga foi fechada e a nova nasceu com outra chave; as compras antigas continuam em João Pessoa.” |
| 6 | `6_medir_tempos.bat` | “A mesma consulta 30 vezes em cada modelo: o estrela é o mais rápido, perto de 3 milissegundos.” |
| 7 | `7_consulta_rollup.bat` | “Uma consulta OLAP: as linhas TOTAL são os subtotais que o ROLLUP gera sozinho.” |
| 8 | Navegador (notebook): **Kernel → Restart Kernel and Run All Cells… → Restart** e rolar a página | “A mineração lendo direto do DW: a regra do flocão com carne de sol e os quatro segmentos de clientes.” |
| 9 | Eclipse: rodar `App.java` → **1** (Clientes) → **2** (Cadastrar). Nome: o seu; CPF: `12312312399`; Cidade: `  natal ` (minúsculo, com espaços); UF: `rn` | “Para fechar, um cliente novo cadastrado pela aplicação, com a cidade digitada de qualquer jeito.” |
| 10 | `4_rodar_etl.bat` de novo | “O ETL roda de novo: entrou uma linha nova em dim_cliente, e a validação continua OK.” |
| 11 | `9_ver_cliente_novo.bat` | “E aqui está ele no Data Warehouse, com chave substituta nova e a cidade padronizada: Natal, RN. Esse é o caminho completo do dado.” |

O texto completo das falas está no roteiro da apresentação.

## Se algo der errado

- **A CargaDados diz "O banco ja possui vendas"**: rode `0_zerar_banco.bat` e repita.
- **Um `.bat` não conecta no banco**: confira se o PostgreSQL está ligado e a senha em `config.bat`.
- **O notebook dá erro**: não precisa rodar de novo; ele já vem com os resultados salvos, é só rolar e mostrar.
- **O Eclipse travou no passo 9**: cadastre o cliente direto pelo pgAdmin com o SQL abaixo e siga do passo 10.

```sql
WITH p AS (INSERT INTO pessoa (nome, cpf, cidade, estado)
           VALUES ('Cliente Demo', '12312312399', '  natal ', 'rn') RETURNING id)
INSERT INTO cliente (id) SELECT id FROM p;
```
