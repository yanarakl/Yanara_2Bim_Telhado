<<<<<<< HEAD
DROP TABLE IF EXISTS produto;
DROP TABLE IF EXISTS mesa;
DROP TABLE IF EXISTS categoria;

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao_categoria VARCHAR(255)
);

CREATE TABLE produto (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao_produto VARCHAR(255),
    preco_produto NUMERIC(10, 2) NOT NULL,
    imagem_produto VARCHAR(255),
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE mesa (
    id_mesa SERIAL PRIMARY KEY,
    numero_mesa INT NOT NULL,
    capacidade_mesa INT NOT NULL,
    localizacao_mesa VARCHAR(100),
    disponivel BOOLEAN NOT NULL
);

INSERT INTO categoria (nome_categoria, descricao_categoria) VALUES
('Cafes', 'Bebidas quentes feitas com cafe'),
('Matchas', 'Bebidas preparadas com matcha'),
('Chas', 'Chas quentes e bebidas infusionadas'),
('Bebidas_Geladas', 'Bebidas frias da cafeteria'),
('Doces', 'Doces de padaria e confeitaria'),
('Bolos', 'Fatias de bolos variados'),
('Sanduiches', 'Lanches salgados preparados na cafeteria'),
('Tortas_e_Quiches', 'Opcoes salgadas assadas'),
('Cafe_da_Manha', 'Itens classicos para cafe da manha'),
('Especialidades_da_Casa', 'Produtos especiais da cafeteria');

INSERT INTO produto 
(nome_produto, descricao_produto, preco_produto, imagem_produto, id_categoria) VALUES
('Espresso', 'Cafe curto e intenso', 7.00, 'img/Espresso.jpg', 1),
('Espresso Duplo', 'Dose dupla de espresso', 10.00, 'img/Espresso.jpg', 1),
('Americano', 'Espresso com agua quente', 9.00, 'img/Americano.jpg', 1),
('Cappuccino', 'Cafe com leite vaporizado e espuma', 13.00, 'img/Cappuccino.jpg', 1),
('Latte', 'Cafe com bastante leite cremoso', 14.00, 'img/Latte.jpg', 1),
('Flat White', 'Cafe com leite em textura cremosa', 15.00, 'img/Flat White.jpg', 1),
('Mocha', 'Cafe com chocolate e leite', 16.00, 'img/Mocha.jpg', 1),
('Macchiato', 'Espresso marcado com espuma de leite', 11.00, 'img/Macchiato.jpg', 1),
('Cafe Coado', 'Cafe filtrado tradicional', 8.00, 'img/Cafe Coado.jpg', 1),
('Cold Brew', 'Cafe extraido a frio', 15.00, 'img/Cold Brew.jpg', 1),
('Affogato', 'Sorvete com espresso quente', 18.00, 'img/Affogato.jpg', 1),

('Matcha Tradicional', 'Matcha quente preparado com agua', 14.00, 'img/matcha-tradicional.jpg', 2),
('Matcha Latte', 'Matcha com leite vaporizado', 16.00, 'img/matcha-latte.jpg', 2),
('Matcha Gelado', 'Matcha servido frio com gelo', 16.00, 'img/matcha-gelado.jpg', 2),
('Matcha com Morango', 'Matcha gelado com calda de morango', 19.00, 'img/matcha-morango.jpg', 2),
('Matcha com Baunilha', 'Matcha latte com toque de baunilha', 18.00, 'img/matcha-baunilha.jpg', 2),
('Matcha Tonico', 'Matcha com agua tonica e gelo', 18.00, 'img/matcha-tonico.jpg', 2),
('Frappe de Matcha', 'Bebida cremosa gelada de matcha', 21.00, 'img/frappe-matcha.jpg', 2),

('Cha Verde', 'Cha leve e herbal', 9.00, 'img/cha-verde.jpg', 3),
('Cha Preto', 'Cha encorpado tradicional', 9.00, 'img/cha-preto.jpg', 3),
('Cha de Jasmim', 'Cha aromatico com jasmim', 10.00, 'img/cha-jasmim.jpg', 3),
('Earl Grey', 'Cha preto com bergamota', 11.00, 'img/earl-grey.jpg', 3),
('Camomila', 'Infusao suave de camomila', 8.00, 'img/camomila.jpg', 3),
('Hortela', 'Cha refrescante de hortela', 8.00, 'img/hortela.jpg', 3),
('Chai Latte', 'Cha com especiarias e leite', 15.00, 'img/chai-latte.jpg', 3),

('Iced Latte', 'Latte gelado com gelo', 15.00, 'img/iced-latte.jpg', 4),
('Iced Americano', 'Americano gelado', 12.00, 'img/iced-americano.jpg', 4),
('Chocolate Gelado', 'Chocolate cremoso servido frio', 14.00, 'img/chocolate-gelado.jpg', 4),
('Milkshake de Baunilha', 'Milkshake cremoso de baunilha', 19.00, 'img/milkshake-baunilha.jpg', 4),
('Milkshake de Matcha', 'Milkshake cremoso de matcha', 21.00, 'img/milkshake-matcha.jpg', 4),
('Limonada', 'Limonada natural gelada', 10.00, 'img/limonada.jpg', 4),
('Soda Italiana', 'Bebida gaseificada com xarope saborizado', 13.00, 'img/soda-italiana.jpg', 4),

('Cookie de Chocolate', 'Cookie com gotas de chocolate', 9.00, 'img/cookie-chocolate.jpg', 5),
('Cookie de Matcha', 'Cookie sabor matcha', 10.00, 'img/cookie-matcha.jpg', 5),
('Brownie', 'Brownie de chocolate intenso', 11.00, 'img/brownie.jpg', 5),
('Cinnamon Roll', 'Pao doce com canela', 13.00, 'img/cinnamon-roll.jpg', 5),
('Croissant', 'Croissant amanteigado', 12.00, 'img/croissant.jpg', 5),
('Pain au Chocolat', 'Massa folhada com chocolate', 14.00, 'img/pain-au-chocolat.jpg', 5),
('Cheesecake', 'Fatia de cheesecake cremosa', 17.00, 'img/cheesecake.jpg', 5),
('Torta de Limao', 'Torta doce com creme de limao', 15.00, 'img/torta-limao.jpg', 5),
('Torta de Morango', 'Torta doce com morangos', 16.00, 'img/torta-morango.jpg', 5),
('Muffin', 'Bolinho macio individual', 10.00, 'img/muffin.jpg', 5),
('Donut', 'Rosquinha doce confeitada', 9.00, 'img/donut.jpg', 5),
('Macaron', 'Doce frances recheado', 8.00, 'img/macaron.jpg', 5),
('Mochi', 'Doce japones macio e recheado', 10.00, 'img/mochi.jpg', 5),

('Bolo de Cenoura', 'Fatia de bolo de cenoura com chocolate', 12.00, 'img/bolo-cenoura.jpg', 6),
('Bolo de Chocolate', 'Fatia de bolo de chocolate', 13.00, 'img/bolo-chocolate.jpg', 6),
('Red Velvet', 'Fatia de bolo red velvet', 15.00, 'img/red-velvet.jpg', 6),
('Bolo de Limao', 'Fatia de bolo de limao', 12.00, 'img/bolo-limao.jpg', 6),
('Bolo de Matcha', 'Fatia de bolo sabor matcha', 15.00, 'img/bolo-matcha.jpg', 6),
('Bolo de Banana', 'Fatia de bolo de banana', 11.00, 'img/bolo-banana.jpg', 6),

('Queijo Quente', 'Sanduiche quente com queijo', 13.00, 'img/queijo-quente.jpg', 7),
('Misto Quente', 'Sanduiche quente com presunto e queijo', 15.00, 'img/misto-quente.jpg', 7),
('Sanduiche Caprese', 'Sanduiche com tomate, queijo e manjericao', 19.00, 'img/caprese.jpg', 7),
('Sanduiche de Frango', 'Sanduiche recheado com frango', 18.00, 'img/sanduiche-frango.jpg', 7),
('Sanduiche Natural', 'Sanduiche leve com recheio natural', 16.00, 'img/sanduiche-natural.jpg', 7),

('Quiche de Alho-Poro', 'Quiche salgada de alho-poro', 17.00, 'img/quiche-alho-poro.jpg', 8),
('Quiche de Queijo', 'Quiche salgada de queijo', 16.00, 'img/quiche-queijo.jpg', 8),
('Torta de Frango', 'Fatia de torta salgada de frango', 15.00, 'img/torta-frango.jpg', 8),
('Empada de Palmito', 'Empada recheada com palmito', 10.00, 'img/empada-palmito.jpg', 8),

('Pao na Chapa', 'Pao aquecido na chapa com manteiga', 8.00, 'img/pao-chapa.jpg', 9),
('Torradas', 'Torradas crocantes com acompanhamento', 9.00, 'img/torradas.jpg', 9),
('Pao de Queijo', 'Pao de queijo tradicional', 7.00, 'img/pao-queijo.jpg', 9),
('Iogurte com Granola', 'Iogurte natural com granola', 14.00, 'img/iogurte-granola.jpg', 9),
('Frutas da Estacao', 'Porcao de frutas frescas', 13.00, 'img/frutas.jpg', 9),

('Matcha Cerimonial', 'Matcha especial de alta qualidade', 24.00, 'img/matcha-cerimonial.jpg', 10),
('Matcha Latte Premium', 'Matcha latte com preparo especial', 23.00, 'img/matcha-premium.jpg', 10),
('Cheesecake de Matcha', 'Cheesecake com sabor de matcha', 19.00, 'img/cheesecake-matcha.jpg', 10),
('Cookie de Matcha com Chocolate Branco', 'Cookie de matcha com chocolate branco', 13.00, 'img/cookie-matcha-branco.jpg', 10),
('Affogato de Matcha', 'Sobremesa gelada com matcha', 22.00, 'img/affogato-matcha.jpg', 10),
('Mochi Artesanal', 'Mochi artesanal recheado', 14.00, 'img/mochi-artesanal.jpg', 10);

INSERT INTO mesa 
(numero_mesa, capacidade_mesa, localizacao_mesa, disponivel) VALUES
(1, 2, 'Area interna', true),
(2, 2, 'Area interna', true),
(3, 4, 'Area interna', true),
(4, 4, 'Area interna', false),
(5, 2, 'Varanda', true),
(6, 4, 'Varanda', true),
(7, 6, 'Varanda', false),
(8, 2, 'Proximo a janela', true),
(9, 4, 'Proximo a janela', true),
(10, 6, 'Sala reservada', true);

=======
DROP TABLE IF EXISTS produto;
DROP TABLE IF EXISTS mesa;
DROP TABLE IF EXISTS categoria;

CREATE TABLE categoria (
    id_categoria SERIAL PRIMARY KEY,
    nome_categoria VARCHAR(100) NOT NULL,
    descricao_categoria VARCHAR(255)
);

CREATE TABLE produto (
    id_produto SERIAL PRIMARY KEY,
    nome_produto VARCHAR(100) NOT NULL,
    descricao_produto VARCHAR(255),
    preco_produto NUMERIC(10, 2) NOT NULL,
    imagem_produto VARCHAR(255),
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE mesa (
    id_mesa SERIAL PRIMARY KEY,
    numero_mesa INT NOT NULL,
    capacidade_mesa INT NOT NULL,
    localizacao_mesa VARCHAR(100),
    disponivel BOOLEAN NOT NULL
);

INSERT INTO categoria (nome_categoria, descricao_categoria) VALUES
('Cafes', 'Bebidas quentes feitas com cafe'),
('Matchas', 'Bebidas preparadas com matcha'),
('Chas', 'Chas quentes e bebidas infusionadas'),
('Bebidas_Geladas', 'Bebidas frias da cafeteria'),
('Doces', 'Doces de padaria e confeitaria'),
('Bolos', 'Fatias de bolos variados'),
('Sanduiches', 'Lanches salgados preparados na cafeteria'),
('Tortas_e_Quiches', 'Opcoes salgadas assadas'),
('Cafe_da_Manha', 'Itens classicos para cafe da manha'),
('Especialidades_da_Casa', 'Produtos especiais da cafeteria');

INSERT INTO produto 
(nome_produto, descricao_produto, preco_produto, imagem_produto, id_categoria) VALUES
('Espresso', 'Cafe curto e intenso', 7.00, 'img/Espresso.jpg', 1),
('Espresso Duplo', 'Dose dupla de espresso', 10.00, 'img/Espresso.jpg', 1),
('Americano', 'Espresso com agua quente', 9.00, 'img/Americano.jpg', 1),
('Cappuccino', 'Cafe com leite vaporizado e espuma', 13.00, 'img/Cappuccino.jpg', 1),
('Latte', 'Cafe com bastante leite cremoso', 14.00, 'img/Latte.jpg', 1),
('Flat White', 'Cafe com leite em textura cremosa', 15.00, 'img/Flat White.jpg', 1),
('Mocha', 'Cafe com chocolate e leite', 16.00, 'img/Mocha.jpg', 1),
('Macchiato', 'Espresso marcado com espuma de leite', 11.00, 'img/Macchiato.jpg', 1),
('Cafe Coado', 'Cafe filtrado tradicional', 8.00, 'img/Cafe Coado.jpg', 1),
('Cold Brew', 'Cafe extraido a frio', 15.00, 'img/Cold Brew.jpg', 1),
('Affogato', 'Sorvete com espresso quente', 18.00, 'img/Affogato.jpg', 1),

('Matcha Tradicional', 'Matcha quente preparado com agua', 14.00, 'img/matcha-tradicional.jpg', 2),
('Matcha Latte', 'Matcha com leite vaporizado', 16.00, 'img/matcha-latte.jpg', 2),
('Matcha Gelado', 'Matcha servido frio com gelo', 16.00, 'img/matcha-gelado.jpg', 2),
('Matcha com Morango', 'Matcha gelado com calda de morango', 19.00, 'img/matcha-morango.jpg', 2),
('Matcha com Baunilha', 'Matcha latte com toque de baunilha', 18.00, 'img/matcha-baunilha.jpg', 2),
('Matcha Tonico', 'Matcha com agua tonica e gelo', 18.00, 'img/matcha-tonico.jpg', 2),
('Frappe de Matcha', 'Bebida cremosa gelada de matcha', 21.00, 'img/frappe-matcha.jpg', 2),

('Cha Verde', 'Cha leve e herbal', 9.00, 'img/cha-verde.jpg', 3),
('Cha Preto', 'Cha encorpado tradicional', 9.00, 'img/cha-preto.jpg', 3),
('Cha de Jasmim', 'Cha aromatico com jasmim', 10.00, 'img/cha-jasmim.jpg', 3),
('Earl Grey', 'Cha preto com bergamota', 11.00, 'img/earl-grey.jpg', 3),
('Camomila', 'Infusao suave de camomila', 8.00, 'img/camomila.jpg', 3),
('Hortela', 'Cha refrescante de hortela', 8.00, 'img/hortela.jpg', 3),
('Chai Latte', 'Cha com especiarias e leite', 15.00, 'img/chai-latte.jpg', 3),

('Iced Latte', 'Latte gelado com gelo', 15.00, 'img/iced-latte.jpg', 4),
('Iced Americano', 'Americano gelado', 12.00, 'img/iced-americano.jpg', 4),
('Chocolate Gelado', 'Chocolate cremoso servido frio', 14.00, 'img/chocolate-gelado.jpg', 4),
('Milkshake de Baunilha', 'Milkshake cremoso de baunilha', 19.00, 'img/milkshake-baunilha.jpg', 4),
('Milkshake de Matcha', 'Milkshake cremoso de matcha', 21.00, 'img/milkshake-matcha.jpg', 4),
('Limonada', 'Limonada natural gelada', 10.00, 'img/limonada.jpg', 4),
('Soda Italiana', 'Bebida gaseificada com xarope saborizado', 13.00, 'img/soda-italiana.jpg', 4),

('Cookie de Chocolate', 'Cookie com gotas de chocolate', 9.00, 'img/cookie-chocolate.jpg', 5),
('Cookie de Matcha', 'Cookie sabor matcha', 10.00, 'img/cookie-matcha.jpg', 5),
('Brownie', 'Brownie de chocolate intenso', 11.00, 'img/brownie.jpg', 5),
('Cinnamon Roll', 'Pao doce com canela', 13.00, 'img/cinnamon-roll.jpg', 5),
('Croissant', 'Croissant amanteigado', 12.00, 'img/croissant.jpg', 5),
('Pain au Chocolat', 'Massa folhada com chocolate', 14.00, 'img/pain-au-chocolat.jpg', 5),
('Cheesecake', 'Fatia de cheesecake cremosa', 17.00, 'img/cheesecake.jpg', 5),
('Torta de Limao', 'Torta doce com creme de limao', 15.00, 'img/torta-limao.jpg', 5),
('Torta de Morango', 'Torta doce com morangos', 16.00, 'img/torta-morango.jpg', 5),
('Muffin', 'Bolinho macio individual', 10.00, 'img/muffin.jpg', 5),
('Donut', 'Rosquinha doce confeitada', 9.00, 'img/donut.jpg', 5),
('Macaron', 'Doce frances recheado', 8.00, 'img/macaron.jpg', 5),
('Mochi', 'Doce japones macio e recheado', 10.00, 'img/mochi.jpg', 5),

('Bolo de Cenoura', 'Fatia de bolo de cenoura com chocolate', 12.00, 'img/bolo-cenoura.jpg', 6),
('Bolo de Chocolate', 'Fatia de bolo de chocolate', 13.00, 'img/bolo-chocolate.jpg', 6),
('Red Velvet', 'Fatia de bolo red velvet', 15.00, 'img/red-velvet.jpg', 6),
('Bolo de Limao', 'Fatia de bolo de limao', 12.00, 'img/bolo-limao.jpg', 6),
('Bolo de Matcha', 'Fatia de bolo sabor matcha', 15.00, 'img/bolo-matcha.jpg', 6),
('Bolo de Banana', 'Fatia de bolo de banana', 11.00, 'img/bolo-banana.jpg', 6),

('Queijo Quente', 'Sanduiche quente com queijo', 13.00, 'img/queijo-quente.jpg', 7),
('Misto Quente', 'Sanduiche quente com presunto e queijo', 15.00, 'img/misto-quente.jpg', 7),
('Sanduiche Caprese', 'Sanduiche com tomate, queijo e manjericao', 19.00, 'img/caprese.jpg', 7),
('Sanduiche de Frango', 'Sanduiche recheado com frango', 18.00, 'img/sanduiche-frango.jpg', 7),
('Sanduiche Natural', 'Sanduiche leve com recheio natural', 16.00, 'img/sanduiche-natural.jpg', 7),

('Quiche de Alho-Poro', 'Quiche salgada de alho-poro', 17.00, 'img/quiche-alho-poro.jpg', 8),
('Quiche de Queijo', 'Quiche salgada de queijo', 16.00, 'img/quiche-queijo.jpg', 8),
('Torta de Frango', 'Fatia de torta salgada de frango', 15.00, 'img/torta-frango.jpg', 8),
('Empada de Palmito', 'Empada recheada com palmito', 10.00, 'img/empada-palmito.jpg', 8),

('Pao na Chapa', 'Pao aquecido na chapa com manteiga', 8.00, 'img/pao-chapa.jpg', 9),
('Torradas', 'Torradas crocantes com acompanhamento', 9.00, 'img/torradas.jpg', 9),
('Pao de Queijo', 'Pao de queijo tradicional', 7.00, 'img/pao-queijo.jpg', 9),
('Iogurte com Granola', 'Iogurte natural com granola', 14.00, 'img/iogurte-granola.jpg', 9),
('Frutas da Estacao', 'Porcao de frutas frescas', 13.00, 'img/frutas.jpg', 9),

('Matcha Cerimonial', 'Matcha especial de alta qualidade', 24.00, 'img/matcha-cerimonial.jpg', 10),
('Matcha Latte Premium', 'Matcha latte com preparo especial', 23.00, 'img/matcha-premium.jpg', 10),
('Cheesecake de Matcha', 'Cheesecake com sabor de matcha', 19.00, 'img/cheesecake-matcha.jpg', 10),
('Cookie de Matcha com Chocolate Branco', 'Cookie de matcha com chocolate branco', 13.00, 'img/cookie-matcha-branco.jpg', 10),
('Affogato de Matcha', 'Sobremesa gelada com matcha', 22.00, 'img/affogato-matcha.jpg', 10),
('Mochi Artesanal', 'Mochi artesanal recheado', 14.00, 'img/mochi-artesanal.jpg', 10);

INSERT INTO mesa 
(numero_mesa, capacidade_mesa, localizacao_mesa, disponivel) VALUES
(1, 2, 'Area interna', true),
(2, 2, 'Area interna', true),
(3, 4, 'Area interna', true),
(4, 4, 'Area interna', false),
(5, 2, 'Varanda', true),
(6, 4, 'Varanda', true),
(7, 6, 'Varanda', false),
(8, 2, 'Proximo a janela', true),
(9, 4, 'Proximo a janela', true),
(10, 6, 'Sala reservada', true);

>>>>>>> a3e905581eb2123ffa0fd397ce96550492e6359b
