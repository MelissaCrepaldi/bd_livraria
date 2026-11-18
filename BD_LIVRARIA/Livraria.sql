CREATE DATABASE livraria_DB;
USE livraria_DB;

-- Tabela Editora
CREATE TABLE tbl_editora (
    Id_editora INT,
    NomeEmpresa VARCHAR(150) NOT NULL,
    TelefoneContato VARCHAR(20),
    EmailCorporativo VARCHAR(150),

    PRIMARY KEY (Id_editora)
);


INSERT INTO tbl_editora
(Id_editora, NomeEmpresa, TelefoneContato, EmailCorporativo)
VALUES
(22,'Leiamais','98765-4321','Leiamais@gmail.com'),
(75,'Leiamenos','12345-6789','Leiamenos@gmail.com'),
(42,'Leiamaisoumenos','56432-1978','Leiamaisemenos@gmail.com'),
(67,'Vamosler','57326-1948','Vamosler@gmail.com'),
(13,'Queroler','4002-8922','Queroler@gmail.com'),
(88,'Sempreler','3322-1144','Sempreler@gmail.com'),
(31,'Novohorizonte','91234-5678','novohorizonte@gmail.com'),
(54,'Paginaaberta','98888-7777','paginaaberta@gmail.com'),
(90,'Livrariando','3221-5566','livrariando@gmail.com'),
(19,'Estantedigital','97766-5544','estantedigital@gmail.com');

SELECT * FROM tbl_editora;


-- Tabela Livro

CREATE TABLE tbl_livro (
    ISBN VARCHAR(20),
    Titulo VARCHAR(200) NOT NULL,
    PrecoVendaAtual DECIMAL(10,2),
    QntEstoque INT NOT NULL,
    AnoPublicacao INT,
    Id_editora INT NOT NULL,

    PRIMARY KEY (ISBN),
    CHECK (QntEstoque >= 0),
    CHECK (PrecoVendaAtual >= 0),
    CONSTRAINT fk_livro_editora
        FOREIGN KEY (Id_editora)
        REFERENCES tbl_editora(Id_editora)
);


INSERT INTO tbl_livro
(ISBN, Titulo, PrecoVendaAtual, QntEstoque, AnoPublicacao, Id_editora)
VALUES
('978-85-359-0277-8','Diário de um banana',227.90,27,2010,22),
('984-62-423-1022-7','Turma da Mônica Jovem',65.52,45,2015,75),
('754-35-429-3456-2','O Pequeno Príncipe',45.96,62,2010,42),
('845-36-552-3597-4','Vivi Viravento',47.72,36,2020,67),
('978-85-740-6045-3','O Menino Maluquinho',63.21,50,2010,13),
('978-85-010-1234-5','Dom Casmurro',39.90,40,1899,88),
('978-85-209-2345-6','Memórias Póstumas de Brás Cubas',42.50,30,1881,31),
('978-85-359-1111-1','A Hora da Estrela',35.00,25,1977,54),
('978-85-254-2222-2','Capitães da Areia',48.90,55,1937,90),
('978-85-030-3333-3','Vidas Secas',44.90,18,1938,19),
('978-85-716-4444-4','Quarto de Despejo',52.00,33,1960,22),
('978-85-359-5555-5','O Cortiço',38.00,42,1890,75),
('978-85-220-6666-6','Macunaíma',41.20,20,1928,42),
('978-85-011-7777-7','Grande Sertão: Veredas',89.90,15,1956,67),
('978-85-333-8888-8','Iracema',29.90,60,1865,13),
('978-85-250-9999-9','O Guarani',32.50,50,1857,88),
('978-85-723-0101-1','Triste Fim de Policarpo Quaresma',36.40,28,1915,31),
('978-85-359-0202-2','Sagarana',55.00,22,1946,54),
('978-85-010-0303-3','Helena',27.90,45,1876,90),
('978-85-359-0404-4','Senhora',34.90,38,1875,19),
('978-85-209-0505-5','A Moreninha',31.00,50,1844,22),
('978-85-359-0606-6','Memórias de um Sargento de Milícias',39.90,35,1854,75),
('978-85-740-0707-7','Clara dos Vanzeler',45.00,19,1948,42),
('978-85-359-0808-8','Cem Anos de Solidão',79.90,65,1967,67),
('978-85-254-0909-9','O Alquimista',49.90,80,1988,13),
('978-85-010-1010-0','Ensaio sobre a Cegueira',69.90,40,1995,88),
('978-85-359-1212-1','A Revolução dos Bichos',42.90,75,1945,31),
('978-85-209-1313-2','1984',54.90,85,1949,54),
('978-85-359-1414-3','O Senhor dos Anéis: A Sociedade do Anel',89.90,30,1954,90),
('978-85-740-1515-4','Harry Potter e a Pedra Filosofal',59.90,90,1997,19);

SELECT * FROM tbl_livro;


-- Tabela Autor
CREATE TABLE tbl_autor (
    Id_autor INT,
    NomeCompleto VARCHAR(150) NOT NULL,
    Nacionalidade VARCHAR(80),
    DataNascimento DATE,

    PRIMARY KEY (Id_autor)
);


INSERT INTO tbl_autor
(Id_autor, NomeCompleto, Nacionalidade, DataNascimento)
VALUES
(164,'Maurício de Sousa','Brasileiro','1935-10-27'),
(165,'Monteiro Lobato','Brasileiro','1882-04-18'),
(166,'Machado de Assis','Brasileiro','1839-06-21'),
(167,'Clarice Lispector','Ucraniana','1920-12-10'),
(168,'J. K. Rowling','Britânica','1965-07-31'),
(169,'Jorge Amado','Brasileiro','1912-08-10'),
(170,'Carlos Drummond de Andrade','Brasileiro','1902-10-31'),
(171,'Cecília Meireles','Brasileira','1901-11-07'),
(172,'Graciliano Ramos','Brasileiro','1892-10-27'),
(173,'José de Alencar','Brasileiro','1829-05-01'),
(174,'Lima Barreto','Brasileiro','1881-05-13'),
(175,'Guimarães Rosa','Brasileiro','1908-06-27'),
(176,'Rachel de Queiroz','Brasileira','1910-11-17'),
(177,'Lygia Fagundes Telles','Brasileira','1923-04-19'),
(178,'Mário de Andrade','Brasileiro','1893-10-09'),
(179,'Oswald de Andrade','Brasileiro','1890-01-11'),
(180,'Manuel Bandeira','Brasileiro','1886-04-19'),
(181,'Vinícius de Moraes','Brasileiro','1913-10-19'),
(182,'Conceição Evaristo','Brasileira','1946-11-29'),
(183,'Paulo Coelho','Brasileiro','1947-08-24'),
(184,'Rubem Fonseca','Brasileiro','1925-05-11'),
(185,'Luis Fernando Verissimo','Brasileiro','1936-09-26'),
(186,'Érico Veríssimo','Brasileiro','1905-12-17'),
(187,'Adélia Prado','Brasileira','1935-12-13'),
(188,'Ariano Suassuna','Brasileiro','1927-06-16'),
(189,'Augusto dos Anjos','Brasileiro','1884-04-20'),
(190,'Aluísio Azevedo','Brasileiro','1857-04-14'),
(191,'Cruz e Sousa','Brasileiro','1861-11-24'),
(192,'Gonçalves Dias','Brasileiro','1823-08-10'),
(193,'Castro Alves','Brasileiro','1847-03-14'),
(194,'Carolina Maria de Jesus','Brasileira','1914-03-14'),
(195,'Stephen King','Americano','1947-09-21'),
(196,'George Orwell','Britânico','1903-06-25'),
(197,'J. R. R. Tolkien','Britânico','1892-01-03'),
(198,'Agatha Christie','Britânica','1890-09-15'),
(199,'William Shakespeare','Britânico','1564-04-26'),
(200,'Jane Austen','Britânica','1775-12-16'),
(201,'Gabriel García Márquez','Colombiano','1927-03-06'),
(202,'Isabel Allende','Chilena','1942-08-02'),
(203,'Miguel de Cervantes','Espanhol','1547-09-29'),
(204,'Dante Alighieri','Italiano','1265-05-29'),
(205,'Fyodor Dostoevsky','Russo','1821-11-11'),
(206,'Leo Tolstoy','Russo','1828-09-09'),
(207,'Victor Hugo','Francês','1802-02-26'),
(208,'Albert Camus','Francês','1913-11-07'),
(209,'Jean-Paul Sartre','Francês','1905-06-21'),
(210,'Friedrich Nietzsche','Alemão','1844-10-15'),
(211,'Franz Kafka','Tcheco','1883-07-03'),
(212,'H. P. Lovecraft','Americano','1890-08-20'),
(213,'Edgar Allan Poe','Americano','1809-01-19');

SELECT * FROM tbl_autor;


-- Tabela Cliente

CREATE TABLE tbl_cliente (
    Id_Cliente INT,
    NomeCompleto VARCHAR(150) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    CPF VARCHAR(14),
    DataCadastro DATE NOT NULL,

    PRIMARY KEY (Id_Cliente),
    UNIQUE (Email)
);


INSERT INTO tbl_cliente
(Id_Cliente, NomeCompleto, Email, CPF, DataCadastro)
VALUES
(71,'Edinaldo Pereira','Edinaldão@gmail.com','123.321.456-50','2022-10-22'),
(73,'Carlos Eduardo Silva','carlos.silva@hotmail.com','789.456.123-99','2023-07-10'),
(74,'Beatriz Oliveira','bia.oli@outlook.com','321.654.987-11','2023-11-05'),
(75,'Marcos Vinícius Santos','marcos.v@gmail.com','654.321.789-22','2024-01-18'),
(76,'Juliana Almeida','ju.almeida@yahoo.com','159.753.486-33','2024-09-30'),
(77,'Lucas Gabriel Souza','lucas.gabriel@gmail.com','456.789.123-44','2025-02-15'),
(78,'Mariana Costa Lima','mariana.lima@outlook.com','741.852.963-55','2025-04-20'),
(79,'Gabriel Henrique Rocha','gabi.rocha@hotmail.com','369.258.147-66','2025-06-12'),
(80,'Camila Rodrigues','camila.rodrigues@gmail.com','951.753.357-77','2025-09-08'),
(81,'Rafael Martins','rafael.martins@yahoo.com','852.963.741-88','2025-11-19');

SELECT * FROM tbl_cliente;


-- Tabela Pedido

CREATE TABLE tbl_pedido (
    Id_Pedido INT,
    DataHora DATETIME,
    ValorTotal DECIMAL(10,2),
    Id_Cliente INT NOT NULL,

    PRIMARY KEY (Id_Pedido),
    CHECK (ValorTotal >= 0),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (Id_Cliente)
        REFERENCES tbl_cliente(Id_Cliente)
);


INSERT INTO tbl_pedido
(Id_Pedido, DataHora, ValorTotal, Id_Cliente)
VALUES
(1562,'2026-10-22T13:22:00',227.90,71),
(1563,'2025-12-11T14:42:00',131.04,73),
(1564,'2025-09-07T15:03:00',45.96,74),
(1565,'2026-04-05T15:14:00',47.72,75),
(1566,'2026-11-17T17:12:00',63.21,76),
(1567,'2026-01-10T10:15:00',79.80,77),
(1568,'2026-02-14T16:40:00',42.50,78),
(1569,'2026-03-03T11:20:00',70.00,79),
(1570,'2026-04-18T09:55:00',97.80,80),
(1571,'2026-05-25T14:10:00',89.80,81);

SELECT * FROM tbl_pedido;


-- Tabela Item Pedido

CREATE TABLE tbl_itempedido (
    Id_ItemPedido INT,
    Quantidade INT NOT NULL,
    PrecoUnitarioVenda DECIMAL(10,2) NOT NULL,
    ISBN VARCHAR(20) NOT NULL,
    Id_Pedido INT NOT NULL,

    PRIMARY KEY (Id_ItemPedido),
    CHECK (Quantidade > 0),
    CHECK (PrecoUnitarioVenda >= 0),
    UNIQUE (Id_Pedido, ISBN),
    CONSTRAINT fk_item_livro
        FOREIGN KEY (ISBN)
        REFERENCES tbl_livro(ISBN),
    CONSTRAINT fk_item_pedido
        FOREIGN KEY (Id_Pedido)
        REFERENCES tbl_pedido(Id_Pedido)
);


INSERT INTO tbl_itempedido
(Id_ItemPedido, Quantidade, PrecoUnitarioVenda, Id_Pedido, ISBN)
VALUES
(50002,1,227.90,1562,'978-85-359-0277-8'),
(60014,2,65.52,1563,'984-62-423-1022-7'),
(42626,1,45.96,1564,'754-35-429-3456-2'),
(67042,1,47.72,1565,'845-36-552-3597-4'),
(78213,1,63.21,1566,'978-85-740-6045-3'),
(78214,2,39.90,1567,'978-85-010-1234-5'),
(78215,1,42.50,1568,'978-85-209-2345-6'),
(78216,2,35.00,1569,'978-85-359-1111-1'),
(78217,2,48.90,1570,'978-85-254-2222-2'),
(78218,2,44.90,1571,'978-85-030-3333-3');

SELECT * FROM tbl_itempedido;


-- Tabela Livro Autor

CREATE TABLE tbl_livro_autor (
    ISBN VARCHAR(20),
    Id_autor INT,

    PRIMARY KEY (ISBN, Id_autor),
    CONSTRAINT fk_livroautor_livro
        FOREIGN KEY (ISBN)
        REFERENCES tbl_livro(ISBN),
    CONSTRAINT fk_livroautor_autor
        FOREIGN KEY (Id_autor)
        REFERENCES tbl_autor(Id_autor)
);


INSERT INTO tbl_livro_autor (ISBN, Id_autor)
VALUES
('978-85-359-0277-8',195),
('984-62-423-1022-7',164),
('754-35-429-3456-2',200),
('845-36-552-3597-4',165),
('978-85-740-6045-3',188),
('978-85-010-1234-5',166),
('978-85-209-2345-6',166),
('978-85-359-1111-1',167),
('978-85-254-2222-2',169),
('978-85-030-3333-3',172),
('978-85-716-4444-4',194),
('978-85-359-5555-5',190),
('978-85-220-6666-6',178),
('978-85-011-7777-7',175),
('978-85-333-8888-8',173),
('978-85-250-9999-9',173),
('978-85-723-0101-1',174),
('978-85-359-0202-2',175),
('978-85-010-0303-3',166),
('978-85-359-0404-4',173),
('978-85-209-0505-5',170),
('978-85-359-0606-6',171),
('978-85-740-0707-7',176),
('978-85-359-0808-8',201),
('978-85-254-0909-9',183),
('978-85-010-1010-0',202),
('978-85-359-1212-1',196),
('978-85-209-1313-2',196),
('978-85-359-1414-3',197),
('978-85-740-1515-4',168);

INSERT INTO tbl_livro_autor (ISBN, Id_autor)
VALUES
('978-85-359-0277-8',198),
('978-85-359-1414-3',199),
('978-85-740-1515-4',213);

SELECT * FROM tbl_livro_autor;

