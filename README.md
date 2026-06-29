<h3>O Telhado</h3><br>
Projeto desenvolvido para a disciplina de Desenvolvimento Web I, no 2º bimestre de 2026.
 <h4>Sobre o projeto </h4>
O Telhado é uma aplicação web de uma cafeteria fictícia. O objetivo do sistema é permitir que os usuários consultem o cardápio, pesquisem produtos pelo nome, 
filtrem os itens por categoria e visualizem as mesas que estão disponíveis para reserva.<br>
O projeto foi desenvolvido utilizando a arquitetura cliente-servidor. A parte do cliente foi feita com HTML, CSS e JavaScript, enquanto o servidor foi 
desenvolvido com Node.js e Express. Para armazenar os dados foi utilizado o PostgreSQL.<br>
A comunicação entre o cliente e o servidor acontece por meio de requisições fetch. O servidor recebe essas requisições, consulta o banco de dados e retorna as informações em formato JSON para serem exibidas na página.<br>
<h4>Funcionalidades</h4>
O sistema conta com as seguintes funcionalidades:<br>
Página inicial com informações sobre o projeto;<br>
Visualização do cardápio completo;<br>
Filtro de produtos por categoria;<br>
Busca de produtos pelo nome;<br>
Página de reservas;<br>
Listagem de todas as mesas cadastradas;<br>
Exibição apenas das mesas que estão disponíveis.<br>
<h4>Tecnologias utilizadas</h4>
HTML<br>
CSS<br>
JavaScript<br>
Node.js<br>
PostgreSQL<br>
<h4>Banco de dados</h4>
O banco de dados foi organizado em tabelas relacionadas entre si.
A tabela categoria armazena os tipos de produtos disponíveis. Já a tabela produto guarda os itens do cardápio e possui uma chave estrangeira que faz referência à categoria correspondente. Também existe a tabela mesa, responsável por armazenar as mesas da cafeteria e informar se estão disponíveis ou não.
O arquivo ”table.sql” contém os comandos necessários para criar e popular todas as tabelas.
<h4>Rotas do servidor</h4>
Listar todas as mesas<br>
GET /Mesas<br>
Retorna todas as mesas cadastradas.<br>
Listar mesas disponíveis<br>
GET /Mesas/Disponiveis<br>
Retorna somente as mesas que estão livres.<br>
Listar o cardápio<br>
GET /Cardapio<br>
Retorna todos os produtos cadastrados.<br>
Filtrar produtos por categoria<br>
GET /Cardapio/:categoria<br>
Exemplo:<br>
GET /Cardapio/Cafes<br>
Retorna apenas os produtos da categoria escolhida<br>
Buscar produto pelo nome<br>
POST /Cardapio/Buscar/:nomeProduto<br>

Exemplo:<br>
POST /Cardapio/Buscar/latte<br>

<h4>Como executar o projeto</h4>
1. Instalar as dependências<br>
No terminal, dentro da pasta do projeto, execute:
npm install<br>

2. Criar o banco de dados<br>
Crie um banco de dados no PostgreSQL e execute o arquivo tables.sql utilizando o PGAdmin4.<br>
3. Configurar o arquivo .env<br>
Na raiz do projeto, crie um arquivo .env com as seguintes informações:<br>
DB_HOST=localhost<br>
DB_PORT=5432<br>
DB_NAME=nome_do_banco<br>
DB_USER=seu_usuario<br>
DB_PASSWORD=sua_senha<br>
PORT=3001<br>

4. Iniciar o servidor<br>
Execute o comando:<br>
node server.js<br>

O servidor será iniciado na porta 3001.<br>
5. Abrir o projeto<br>
Depois que o servidor estiver em execução, abra os arquivos HTML da pasta public no navegador ou acesse a página inicial caso o servidor esteja 
configurado para servir arquivos estáticos.<br>
Arquivo principal:<br>
public/index.html<br>

Funcionamento do sistema<br>
O funcionamento da aplicação segue um fluxo simples:<br>
O usuário acessa uma página da aplicação.<br>
O JavaScript envia uma requisição para o servidor utilizando fetch.<br>
O servidor recebe a requisição e consulta o banco de dados.<br>
O PostgreSQL retorna as informações solicitadas.<br>
O servidor envia os dados em formato JSON.<br>
Por fim, o JavaScript processa a resposta e exibe as informações na tela.<br>
<h4>Ajudas utilizadas</h4>
Durante o projeto, utilizei o Codex como ferramenta de apoio para esclarecer dúvidas, identificar erros e entender como resolver alguns problemas. 
Em vez de copiar códigos prontos, procurei desenvolver cada parte do projeto por conta própria, usando as explicações apenas como orientação.

