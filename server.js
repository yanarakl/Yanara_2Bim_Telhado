const express = require('express');
const os = require('os');
const { Pool } = require('pg');
require('dotenv').config();

const app = express();
const port = process.env.PORT || 3001;

// Configuração do pool de conexão com PostgreSQL
const pool = new Pool({
  host: process.env.DB_HOST,
  port: process.env.DB_PORT,
  database: process.env.DB_NAME,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  ssl: {
    rejectUnauthorized: false
  }
});

// Middleware para parsear JSON
app.use(express.json());

// Middleware CORS para permitir qualquer orige
app.use((req, res, next) => {
  res.header('Access-Control-Allow-Origin', '*');
  res.header('Access-Control-Allow-Methods', 'GET, POST');
  res.header('Access-Control-Allow-Headers', 'Content-Type');
  next();
});

// Rota para listar todas as pessoas
app.get('/Mesas', async (req, res) => {
  try {
    const query = 'SELECT * FROM public.mesa ORDER BY numero_mesa';
    const result = await pool.query(query);

    const mesas = result.rows.map(mesa => {

      return {
        id_mesa: mesa.id_mesa,
        numero_mesa: mesa.numero_mesa,
        capacidade_mesa: mesa.capacidade_mesa,
        localizacao_mesa: mesa.localizacao_mesa,
        disponivel: mesa.disponivel
      };
      
    });
    res.json({
      sucesso: true,
      mesas: mesas
    });

  } catch (error) {
    console.error('Erro ao listar mesas:', error);
    res.status(500).json({
      sucesso: false,
      mensagem: 'Erro interno do servidor'
    });
  }
});

app.get('/Cardapio', async(req, res) => {
  try {
    const query = 'SELECT * FROM public.produto ORDER BY nome_produto';
    const result = await pool.query(query);
  

    const cardapio = result.rows.map(item =>{
      return {
        id_produto: item.id_produto,
        nome_produto: item.nome_produto,
        categoria_produto: item.categoria_produto,
        preco_produto: item.preco_produto,
        descricao_produto: item.descricao_produto,
        imagem_produto: item.imagem_produto
      };
    } );

    res.json({
      sucesso: true,
      cardapio: cardapio
    });
  }catch (error) {
    console.error('Erro ao listar cardápio:', error);
    res.status(500).json({
      sucesso: false,
      mensagem: 'Erro interno do servidor'
    });
  }
  
  
});

app.get('/Cardapio/:categoria' , async (req, res)=>{
  try{
    const categoria = req.params.categoria;
          const query = 'SELECT  nome_produto,  preco_produto,  descricao_produto,  imagem_produto FROM public.produto p, public.categoria c WHERE c.nome_categoria = $1 AND c.id_categoria = p.id_categoria ORDER BY nome_produto';
          const result = await pool.query(query, [categoria]);
    const produtos = result.rows.map(item =>{
      return{
        nome_produto: item.nome_produto,
        preco_produto: item.preco_produto,
        descricao_produto: item.descricao_produto,
        imagem_produto: item.imagem_produto
      }
    } );

    res.json({
      sucesso: true,
      produtos: produtos
    });
  } catch (error) {
    console.error('Erro ao listar categorias:', error);
    res.status(500).json({
      sucesso: false,
      mensagem: 'Erro interno do servidor'
    });
  }
});

app.get('/Mesas/Disponiveis', async (req, res) => {
  try {
    const query = 'SELECT * FROM public.mesa WHERE disponivel = true ORDER BY numero_mesa';
    const result = await pool.query (query);

    const mesasDisponiveis = result.rows.map(mesa => {
      return {
        id_mesa: mesa.id_mesa,
        numero_mesa: mesa.numero_mesa,
        capacidade_mesa: mesa.capacidade_mesa,
        localizacao_mesa: mesa.localizacao_mesa,
        disponivel: mesa.disponivel
      };
    });

    res.json({
      sucesso: true,
      mesas: mesasDisponiveis
    });
  } catch (error) {
    console.error('Erro ao listar mesas disponíveis:', error);
    res.status(500).json({
      sucesso: false,
      mensagem: 'Erro interno do servidor'
    });
  }
});

app.post('/Cardapio/Buscar/:nomeProduto', async (req, res) => {
  try {
    const nomeProduto = req.params.nomeProduto;
    const query = 'SELECT * FROM public.produto WHERE nome_produto ILIKE $1 ORDER BY nome_produto';
    const result = await pool.query(query, [`%${nomeProduto}%`]);

    const produtosEncontrados = result.rows.map(item => {
      return {
        id_produto: item.id_produto,
        nome_produto: item.nome_produto,
        categoria_produto: item.categoria_produto,
        preco_produto: item.preco_produto,
        descricao_produto: item.descricao_produto,
        imagem_produto: item.imagem_produto
      };
    });

    res.json({
      sucesso: true,
      produtos: produtosEncontrados
    });
  } catch (error) {
    console.error('Erro ao buscar produto:', error);
    res.status(500).json({
      sucesso: false,
      mensagem: 'Erro interno do servidor'
    });
  }
});


const obterIP = () => {
  const interfaces = os.networkInterfaces();
  for (let nomeInterface in interfaces) {
    for (let info of interfaces[nomeInterface]) {
      if (info.family === 'IPv4' && !info.internal) return info.address;
    }
  }
  return 'localhost';
};

const ip = obterIP();

app.listen(port, '0.0.0.0', () => {
  console.log(`Servidor rodando em http://${ip}:${port}`);
  console.log(`Rotas disponíveis:`);
  console.log(`  GET http://${ip}:${port}/Mesas -mesas`);
  console.log(`  GET http://${ip}:${port}/Cardapio -cardápio`);
  console.log(`  GET http://${ip}:${port}/Categorias -categorias`);
  console.log(`  GET http://${ip}:${port}/Mesas/Disponiveis -mesas disponíveis`);
  console.log(`  POST http://${ip}:${port}/Cardapio/Buscar/:nomeProduto -buscar produto`);
});