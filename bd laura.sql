
-- Schema mydb
CREATE SCHEMA mydb DEFAULT CHARACTER SET utf8 ;
USE mydb;

-- estado
CREATE TABLE estado (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) NULL,
  uf VARCHAR(2) NULL,
  PRIMARY KEY (id));

-- cidade
CREATE TABLE cidade (
  id INT NOT NULL AUTO_INCREMENT,
  id_estado INT NOT NULL,
  nome VARCHAR(100) NULL,
  PRIMARY KEY (id),
  INDEX fk_cidade_estado_idx (id_estado ASC),
  CONSTRAINT fk_cidade_estado
    FOREIGN KEY (id_estado)
    REFERENCES estado (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- endereço
CREATE TABLE endereco (
  id INT NOT NULL AUTO_INCREMENT,
  id_cidade INT NOT NULL,
  logradouro VARCHAR(100) NULL,
  numero INT(8) NULL,
  bairro VARCHAR(50) NULL,
  complemento VARCHAR(150) NULL,
  cep VARCHAR(9) NULL,
  PRIMARY KEY (id),
  INDEX fk_endereco_cidade1_idx (id_cidade ASC),
  CONSTRAINT fk_endereco_cidade1
    FOREIGN KEY (id_cidade)
    REFERENCES cidade (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- telefone
CREATE TABLE  telefone (
  id INT NOT NULL,
  numero VARCHAR(15) NULL,
  tipo TINYINT(1) NULL,
  PRIMARY KEY (id));

-- email 
CREATE TABLE email (
  id INT NOT NULL AUTO_INCREMENT,
  endereco VARCHAR(200) NULL,
  PRIMARY KEY (id));

-- Table banco
CREATE TABLE banco (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(150) NULL,
  cpf VARCHAR(14) NULL,
  numero_banco SMALLINT(3) NULL,
  numero_agencia SMALLINT(4) NULL,
  numero_conta INT(8) NULL,
  variacao_conta SMALLINT(3) NULL,
  PRIMARY KEY (id));

-- Table cargo
CREATE TABLE cargo (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) NULL,
  PRIMARY KEY (id));

-- cliente
CREATE TABLE cliente (
  id INT NOT NULL AUTO_INCREMENT,
  id_endereco INT NOT NULL,
  nome VARCHAR(150) NULL,
  cnpj VARCHAR(18) NULL,
  cpf VARCHAR(14) NULL,
  ie VARCHAR(30) NULL,
  rg VARCHAR(30) NULL,
  PRIMARY KEY (id),
  INDEX fk_cliente_endereco1_idx (id_endereco ASC),
  CONSTRAINT fk_cliente_endereco1
    FOREIGN KEY (id_endereco)
    REFERENCES endereco (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- cliente_telefone
CREATE TABLE cliente_telefone (
  id_telefone INT NOT NULL,
  id_cliente INT NOT NULL,
  PRIMARY KEY (id_telefone, id_cliente),
  INDEX fk_telefone_has_cliente_cliente1_idx (id_cliente ASC),
  INDEX fk_telefone_has_cliente_telefone1_idx (id_telefone ASC),
  CONSTRAINT fk_telefone_has_cliente_telefone1
    FOREIGN KEY (id_telefone)
    REFERENCES telefone (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_telefone_has_cliente_cliente1
    FOREIGN KEY (id_cliente)
    REFERENCES cliente (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- cliente_email
CREATE TABLE cliente_email (
  id_email INT NOT NULL,
  id_cliente INT NOT NULL,
  PRIMARY KEY (id_email, id_cliente),
  INDEX fk_email_has_cliente_cliente1_idx (id_cliente ASC),
  INDEX fk_email_has_cliente_email1_idx (id_email ASC),
  CONSTRAINT fk_email_has_cliente_email1
    FOREIGN KEY (id_email)
    REFERENCES email (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_email_has_cliente_cliente1
    FOREIGN KEY (id_cliente)
    REFERENCES cliente (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- Table equipe
CREATE TABLE equipe (
  id INT NOT NULL AUTO_INCREMENT,
  titulo VARCHAR(100) NULL,
  setor TINYINT(1) NULL,
  PRIMARY KEY (id))
;

-- Table status
CREATE TABLE status (
  id INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(50) NULL,
  PRIMARY KEY (id))
;


-- Table funcionario
CREATE TABLE funcionario (
  id INT NOT NULL AUTO_INCREMENT,
  id_equipe INT NOT NULL,
  id_endereco INT NOT NULL,
  id_banco INT NOT NULL,
  id_cargo INT NOT NULL,
  ramal SMALLINT(4) NULL,
  salario DECIMAL(8,2) NULL,
  PRIMARY KEY (id),
  INDEX fk_funcionario_equipe1_idx (id_equipe ASC),
  INDEX fk_funcionario_endereco1_idx (id_endereco ASC),
  INDEX fk_funcionario_banco1_idx (id_banco ASC),
  INDEX fk_funcionario_cargo1_idx (id_cargo ASC),
  CONSTRAINT fk_funcionario_equipe1
    FOREIGN KEY (id_equipe)
    REFERENCES equipe (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_funcionario_endereco1
    FOREIGN KEY (id_endereco)
    REFERENCES endereco (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_funcionario_banco1
    FOREIGN KEY (id_banco)
    REFERENCES banco (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_funcionario_cargo1
    FOREIGN KEY (id_cargo)
    REFERENCES cargo (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;

-- Table funcionario_email
CREATE TABLE funcionario_email (
  id_email INT NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_email, id_funcionario),
  INDEX fk_email_has_funcionario_funcionario1_idx (id_funcionario ASC),
  INDEX fk_email_has_funcionario_email1_idx (id_email ASC),
  CONSTRAINT fk_email_has_funcionario_email1
    FOREIGN KEY (id_email)
    REFERENCES email (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_email_has_funcionario_funcionario1
    FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
;

-- Table funcionario_telefone
CREATE TABLE funcionario_telefone (
  id_telefone INT NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_telefone, id_funcionario),
  INDEX fk_telefone_has_funcionario_funcionario1_idx (id_funcionario ASC),
  INDEX fk_telefone_has_funcionario_telefone1_idx (id_telefone ASC),
  CONSTRAINT fk_telefone_has_funcionario_telefone1
    FOREIGN KEY (id_telefone)
    REFERENCES telefone (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_telefone_has_funcionario_funcionario1
    FOREIGN KEY (id_funcionario)
    REFERENCES funcionario (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);

-- Table projeto
CREATE TABLE projeto (
  id INT NOT NULL AUTO_INCREMENT,
  id_cliente INT NOT NULL,
  id_equipe_desenvolvimento INT NOT NULL,
  id_equipe_montagem INT NOT NULL,
  id_status INT NOT NULL,
  descricao VARCHAR(100) NULL,
  url_projeto VARCHAR(200) NULL,
  url_orcamento VARCHAR(200) NULL,
  data_aprovacao DATE NULL,
  data_inicio DATE NULL,
  data_previsao_termino DATE NULL,
  data_montagem DATE NULL,
  data_termino DATE NULL,
  PRIMARY KEY (id),
  INDEX fk_projeto_cliente1_idx (id_cliente ASC),
  INDEX fk_projeto_status1_idx (id_status ASC),
  INDEX fk_projeto_equipe1_idx (id_equipe_desenvolvimento ASC),
  INDEX fk_projeto_equipe2_idx (id_equipe_montagem ASC),
  CONSTRAINT fk_projeto_cliente1
    FOREIGN KEY (id_cliente)
    REFERENCES cliente (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_projeto_status1
    FOREIGN KEY (id_status)
    REFERENCES status (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_projeto_equipe1
    FOREIGN KEY (id_equipe_desenvolvimento)
    REFERENCES equipe (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT fk_projeto_equipe2
    FOREIGN KEY (id_equipe_montagem)
    REFERENCES equipe (id)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION);
    
    USE mydb;

-- estado
INSERT INTO estado (id, nome, uf) VALUES
(1, 'Santa Catarina', 'SC'),
(2, 'Paraná', 'PR'),
(3, 'Rio Grande do Sul', 'RS');

-- cidade
INSERT INTO cidade (id, id_estado, nome) VALUES
(1, 1, 'Florianópolis'),
(2, 1, 'Tijucas'),
(3, 1, 'Blumenau'),
(4, 1, 'Joinville'),
(5, 2, 'Curitiba'),
(6, 2, 'Londrina'),
(7, 3, 'Porto Alegre'),
(8, 3, 'Caxias do Sul');

-- endereco
INSERT INTO endereco 
(id, id_cidade, logradouro, numero, bairro, complemento, cep) VALUES
(1, 1, 'Rua Exemplo 1', 379, 'Bairro 9', 'Complemento 1', '88000-101'),
(2, 3, 'Rua Exemplo 2', 592, 'Bairro 5', 'Complemento 2', '88000-102'),
(3, 6, 'Rua Exemplo 3', 697, 'Bairro 3', 'Complemento 3', '88000-103'),
(4, 5, 'Rua Exemplo 4', 332, 'Bairro 6', 'Complemento 4', '88000-104'),
(5, 5, 'Rua Exemplo 5', 419, 'Bairro 5', 'Complemento 5', '88000-105'),
(6, 8, 'Rua Exemplo 6', 551, 'Bairro 1', 'Complemento 6', '88000-106'),
(7, 4, 'Rua Exemplo 7', 792, 'Bairro 1', 'Complemento 7', '88000-107'),
(8, 2, 'Rua Exemplo 8', 917, 'Bairro 4', 'Complemento 8', '88000-108'),
(9, 3, 'Rua Exemplo 9', 155, 'Bairro 8', 'Complemento 9', '88000-109'),
(10, 3, 'Rua Exemplo 10', 506, 'Bairro 6', 'Complemento 10', '88000-110'),
(11, 8, 'Rua Exemplo 11', 132, 'Bairro 1', 'Complemento 11', '88000-111'),
(12, 1, 'Rua Exemplo 12', 981, 'Bairro 6', 'Complemento 12', '88000-112'),
(13, 7, 'Rua Exemplo 13', 207, 'Bairro 7', 'Complemento 13', '88000-113'),
(14, 5, 'Rua Exemplo 14', 59, 'Bairro 7', 'Complemento 14', '88000-114'),
(15, 7, 'Rua Exemplo 15', 353, 'Bairro 5', 'Complemento 15', '88000-115'),
(16, 2, 'Rua Exemplo 16', 402, 'Bairro 3', 'Complemento 16', '88000-116'),
(17, 7, 'Rua Exemplo 17', 722, 'Bairro 8', 'Complemento 17', '88000-117'),
(18, 5, 'Rua Exemplo 18', 523, 'Bairro 10', 'Complemento 18', '88000-118'),
(19, 6, 'Rua Exemplo 19', 899, 'Bairro 6', 'Complemento 19', '88000-119'),
(20, 4, 'Rua Exemplo 20', 445, 'Bairro 3', 'Complemento 20', '88000-120'),
(21, 8, 'Rua Exemplo 21', 969, 'Bairro 9', 'Complemento 21', '88000-121'),
(22, 6, 'Rua Exemplo 22', 296, 'Bairro 10', 'Complemento 22', '88000-122'),
(23, 1, 'Rua Exemplo 23', 296, 'Bairro 6', 'Complemento 23', '88000-123'),
(24, 5, 'Rua Exemplo 24', 457, 'Bairro 5', 'Complemento 24', '88000-124'),
(25, 3, 'Rua Exemplo 25', 598, 'Bairro 10', 'Complemento 25', '88000-125'),
(26, 8, 'Rua Exemplo 26', 145, 'Bairro 6', 'Complemento 26', '88000-126'),
(27, 5, 'Rua Exemplo 27', 823, 'Bairro 10', 'Complemento 27', '88000-127'),
(28, 4, 'Rua Exemplo 28', 462, 'Bairro 10', 'Complemento 28', '88000-128'),
(29, 6, 'Rua Exemplo 29', 405, 'Bairro 9', 'Complemento 29', '88000-129'),
(30, 5, 'Rua Exemplo 30', 737, 'Bairro 4', 'Complemento 30', '88000-130'),
(31, 8, 'Rua Exemplo 31', 700, 'Bairro 3', 'Complemento 31', '88000-131'),
(32, 4, 'Rua Exemplo 32', 483, 'Bairro 5', 'Complemento 32', '88000-132'),
(33, 8, 'Rua Exemplo 33', 891, 'Bairro 4', 'Complemento 33', '88000-133'),
(34, 4, 'Rua Exemplo 34', 455, 'Bairro 4', 'Complemento 34', '88000-134'),
(35, 4, 'Rua Exemplo 35', 397, 'Bairro 3', 'Complemento 35', '88000-135'),
(36, 6, 'Rua Exemplo 36', 306, 'Bairro 8', 'Complemento 36', '88000-136'),
(37, 3, 'Rua Exemplo 37', 459, 'Bairro 10', 'Complemento 37', '88000-137'),
(38, 7, 'Rua Exemplo 38', 905, 'Bairro 5', 'Complemento 38', '88000-138'),
(39, 1, 'Rua Exemplo 39', 829, 'Bairro 4', 'Complemento 39', '88000-139'),
(40, 2, 'Rua Exemplo 40', 363, 'Bairro 5', 'Complemento 40', '88000-140');

-- telefone
INSERT INTO telefone (id, numero, tipo) VALUES
(1, '(43)98870-9700', 0),
(2, '(45)91909-7258', 1),
(3, '(41)95023-3797', 1),
(4, '(43)92740-6753', 0),
(5, '(46)96195-6334', 0),
(6, '(44)93710-3232', 0),
(7, '(42)99452-1484', 0),
(8, '(42)97500-8523', 0),
(9, '(49)94230-1412', 0),
(10, '(43)98915-9968', 0),
(11, '(49)94055-7709', 0),
(12, '(45)93419-1785', 0),
(13, '(41)94054-9285', 0),
(14, '(48)95826-6713', 1),
(15, '(46)99956-6811', 0),
(16, '(46)91368-4545', 0),
(17, '(49)98263-3237', 0),
(18, '(48)93154-4813', 1),
(19, '(47)96272-8773', 0),
(20, '(47)92122-4969', 1),
(21, '(47)99095-2274', 1),
(22, '(48)95218-3084', 0),
(23, '(44)97717-2453', 1),
(24, '(42)93624-5074', 1),
(25, '(44)99696-7158', 1),
(26, '(42)92323-1048', 1),
(27, '(47)95668-7309', 1),
(28, '(48)93309-5635', 1),
(29, '(43)91130-9179', 1),
(30, '(47)95274-8162', 1),
(31, '(43)91159-7608', 1),
(32, '(46)94246-5461', 1),
(33, '(43)99068-2512', 1),
(34, '(45)99302-8627', 1),
(35, '(44)96266-3411', 0),
(36, '(49)95168-7333', 1),
(37, '(41)97611-1142', 1),
(38, '(47)96919-6455', 0),
(39, '(47)94191-7757', 1),
(40, '(42)93777-6815', 0),
(41, '(43)99063-4183', 1),
(42, '(48)99633-9983', 1),
(43, '(43)99060-4910', 1),
(44, '(44)95408-6077', 1),
(45, '(43)91180-7513', 1),
(46, '(47)95326-7650', 1),
(47, '(41)92704-1533', 0),
(48, '(42)98594-6229', 0),
(49, '(48)96314-4750', 1),
(50, '(48)93025-6857', 1),
(51, '(42)94026-6140', 1),
(52, '(47)93262-1344', 0),
(53, '(49)95214-3511', 0),
(54, '(41)92697-9891', 1),
(55, '(47)93536-8562', 1),
(56, '(47)96438-4901', 1),
(57, '(46)93167-2715', 1),
(58, '(43)99249-8207', 0),
(59, '(46)99196-1593', 0),
(60, '(47)94436-6842', 0);

-- email
INSERT INTO email (id, endereco) VALUES
(1, 'usuario1@empresa1.com'),
(2, 'usuario2@empresa2.com'),
(3, 'usuario3@empresa3.com'),
(4, 'usuario4@empresa4.com'),
(5, 'usuario5@empresa5.com'),
(6, 'usuario6@empresa6.com'),
(7, 'usuario7@empresa7.com'),
(8, 'usuario8@empresa8.com'),
(9, 'usuario9@empresa9.com'),
(10, 'usuario10@empresa0.com'),
(11, 'usuario11@empresa1.com'),
(12, 'usuario12@empresa2.com'),
(13, 'usuario13@empresa3.com'),
(14, 'usuario14@empresa4.com'),
(15, 'usuario15@empresa5.com'),
(16, 'usuario16@empresa6.com'),
(17, 'usuario17@empresa7.com'),
(18, 'usuario18@empresa8.com'),
(19, 'usuario19@empresa9.com'),
(20, 'usuario20@empresa0.com'),
(21, 'usuario21@empresa1.com'),
(22, 'usuario22@empresa2.com'),
(23, 'usuario23@empresa3.com'),
(24, 'usuario24@empresa4.com'),
(25, 'usuario25@empresa5.com'),
(26, 'usuario26@empresa6.com'),
(27, 'usuario27@empresa7.com'),
(28, 'usuario28@empresa8.com'),
(29, 'usuario29@empresa9.com'),
(30, 'usuario30@empresa0.com'),
(31, 'usuario31@empresa1.com'),
(32, 'usuario32@empresa2.com'),
(33, 'usuario33@empresa3.com'),
(34, 'usuario34@empresa4.com'),
(35, 'usuario35@empresa5.com'),
(36, 'usuario36@empresa6.com'),
(37, 'usuario37@empresa7.com'),
(38, 'usuario38@empresa8.com'),
(39, 'usuario39@empresa9.com'),
(40, 'usuario40@empresa0.com'),
(41, 'usuario41@empresa1.com'),
(42, 'usuario42@empresa2.com'),
(43, 'usuario43@empresa3.com'),
(44, 'usuario44@empresa4.com'),
(45, 'usuario45@empresa5.com'),
(46, 'usuario46@empresa6.com'),
(47, 'usuario47@empresa7.com'),
(48, 'usuario48@empresa8.com'),
(49, 'usuario49@empresa9.com'),
(50, 'usuario50@empresa0.com'),
(51, 'usuario51@empresa1.com'),
(52, 'usuario52@empresa2.com'),
(53, 'usuario53@empresa3.com'),
(54, 'usuario54@empresa4.com'),
(55, 'usuario55@empresa5.com'),
(56, 'usuario56@empresa6.com'),
(57, 'usuario57@empresa7.com'),
(58, 'usuario58@empresa8.com'),
(59, 'usuario59@empresa9.com'),
(60, 'usuario60@empresa0.com');

-- banco
INSERT INTO banco
(id, nome, cpf, numero_banco, numero_agencia, numero_conta, variacao_conta) VALUES
(1, 'Banco 1', '000.111.222-01', 101, 1001, 20000001, 52),
(2, 'Banco 2', '000.111.222-02', 102, 1002, 20000002, 30),
(3, 'Banco 3', '000.111.222-03', 103, 1003, 20000003, 52),
(4, 'Banco 4', '000.111.222-04', 104, 1004, 20000004, 42),
(5, 'Banco 5', '000.111.222-05', 105, 1005, 20000005, 4),
(6, 'Banco 6', '000.111.222-06', 106, 1006, 20000006, 16),
(7, 'Banco 7', '000.111.222-07', 107, 1007, 20000007, 91),
(8, 'Banco 8', '000.111.222-08', 108, 1008, 20000008, 84),
(9, 'Banco 9', '000.111.222-09', 109, 1009, 20000009, 10),
(10, 'Banco 10', '000.111.222-10', 110, 1010, 20000010, 92),
(11, 'Banco 11', '000.111.222-11', 111, 1011, 20000011, 9),
(12, 'Banco 12', '000.111.222-12', 112, 1012, 20000012, 88),
(13, 'Banco 13', '000.111.222-13', 113, 1013, 20000013, 9),
(14, 'Banco 14', '000.111.222-14', 114, 1014, 20000014, 6),
(15, 'Banco 15', '000.111.222-15', 115, 1015, 20000015, 44);

-- cargo
INSERT INTO cargo (id, nome) VALUES
(1, 'Desenvolvedor Backend'),
(2, 'Desenvolvedor Frontend'),
(3, 'QA'),
(4, 'UX Designer'),
(5, 'Analista de Sistemas'),
(6, 'Gerente de Projetos'),
(7, 'DBA'),
(8, 'DevOps'),
(9, 'Montador'),
(10, 'Suporte Técnico');

-- cliente
INSERT INTO cliente
(id, id_endereco, nome, cnpj, cpf, ie, rg) VALUES
(1, 13, 'Empresa 1 LTDA', '12.345.001/0001-90', NULL, '201803', NULL),
(2, 26, 'Cliente Pessoa 2', NULL, '111.222.333-02', NULL, 'RG00002'),
(3, 2, 'Empresa 3 LTDA', '12.345.003/0001-90', NULL, '867379', NULL),
(4, 10, 'Cliente Pessoa 4', NULL, '111.222.333-04', NULL, 'RG00004'),
(5, 29, 'Empresa 5 LTDA', '12.345.005/0001-90', NULL, '948810', NULL),
(6, 31, 'Cliente Pessoa 6', NULL, '111.222.333-06', NULL, 'RG00006'),
(7, 20, 'Empresa 7 LTDA', '12.345.007/0001-90', NULL, '565493', NULL),
(8, 28, 'Cliente Pessoa 8', NULL, '111.222.333-08', NULL, 'RG00008'),
(9, 23, 'Empresa 9 LTDA', '12.345.009/0001-90', NULL, '425237', NULL),
(10, 35, 'Cliente Pessoa 10', NULL, '111.222.333-10', NULL, 'RG00010'),
(11, 16, 'Empresa 11 LTDA', '12.345.011/0001-90', NULL, '749354', NULL),
(12, 6, 'Cliente Pessoa 12', NULL, '111.222.333-12', NULL, 'RG00012'),
(13, 7, 'Empresa 13 LTDA', '12.345.013/0001-90', NULL, '212551', NULL),
(14, 30, 'Cliente Pessoa 14', NULL, '111.222.333-14', NULL, 'RG00014'),
(15, 22, 'Empresa 15 LTDA', '12.345.015/0001-90', NULL, '440262', NULL),
(16, 26, 'Cliente Pessoa 16', NULL, '111.222.333-16', NULL, 'RG00016'),
(17, 14, 'Empresa 17 LTDA', '12.345.017/0001-90', NULL, '345017', NULL),
(18, 16, 'Cliente Pessoa 18', NULL, '111.222.333-18', NULL, 'RG00018'),
(19, 38, 'Empresa 19 LTDA', '12.345.019/0001-90', NULL, '503434', NULL),
(20, 23, 'Cliente Pessoa 20', NULL, '111.222.333-20', NULL, 'RG00020'),
(21, 24, 'Empresa 21 LTDA', '12.345.021/0001-90', NULL, '447011', NULL),
(22, 2, 'Cliente Pessoa 22', NULL, '111.222.333-22', NULL, 'RG00022'),
(23, 34, 'Empresa 23 LTDA', '12.345.023/0001-90', NULL, '450472', NULL),
(24, 15, 'Cliente Pessoa 24', NULL, '111.222.333-24', NULL, 'RG00024'),
(25, 15, 'Empresa 25 LTDA', '12.345.025/0001-90', NULL, '382478', NULL),
(26, 38, 'Cliente Pessoa 26', NULL, '111.222.333-26', NULL, 'RG00026'),
(27, 12, 'Empresa 27 LTDA', '12.345.027/0001-90', NULL, '277480', NULL),
(28, 32, 'Cliente Pessoa 28', NULL, '111.222.333-28', NULL, 'RG00028'),
(29, 30, 'Empresa 29 LTDA', '12.345.029/0001-90', NULL, '500090', NULL),
(30, 17, 'Cliente Pessoa 30', NULL, '111.222.333-30', NULL, 'RG00030');

-- cliente_telefone
INSERT INTO cliente_telefone (id_telefone, id_cliente) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30);

-- cliente_email
INSERT INTO cliente_email (id_email, id_cliente) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30);

-- equipe
INSERT INTO equipe (id, titulo, setor) VALUES
(1, 'Equipe Backend', 1),
(2, 'Equipe Frontend', 1),
(3, 'Equipe Mobile', 1),
(4, 'Equipe QA', 2),
(5, 'Equipe Infraestrutura', 3),
(6, 'Equipe Montagem', 4),
(7, 'Equipe Manutenção', 4),
(8, 'Equipe Pintura', 4);

-- status
INSERT INTO status (id, nome) VALUES
(1, 'Em análise'),
(2, 'Aprovado'),
(3, 'Em desenvolvimento'),
(4, 'Em testes'),
(5, 'Finalizado');

-- funcionario
INSERT INTO funcionario
(id, id_equipe, id_endereco, id_banco, id_cargo, ramal, salario) VALUES
(1, 2, 14, 2, 7, 1001, 12674.00),
(2, 6, 20, 5, 3, 1002, 5387.00),
(3, 4, 23, 11, 8, 1003, 14702.00),
(4, 2, 38, 1, 3, 1004, 14737.00),
(5, 6, 3, 14, 5, 1005, 10559.00),
(6, 6, 24, 12, 4, 1006, 14605.00),
(7, 6, 14, 15, 2, 1007, 3267.00),
(8, 1, 28, 11, 4, 1008, 13693.00),
(9, 6, 14, 8, 4, 1009, 6363.00),
(10, 2, 10, 3, 5, 1010, 12516.00),
(11, 3, 13, 13, 8, 1011, 7042.00),
(12, 4, 24, 6, 7, 1012, 9002.00),
(13, 4, 32, 1, 9, 1013, 10145.00),
(14, 5, 39, 12, 3, 1014, 7644.00),
(15, 5, 22, 4, 9, 1015, 8389.00),
(16, 1, 11, 1, 8, 1016, 14985.00),
(17, 2, 17, 13, 1, 1017, 4677.00),
(18, 1, 22, 13, 5, 1018, 14737.00),
(19, 6, 25, 3, 7, 1019, 14019.00),
(20, 1, 8, 1, 10, 1020, 9101.00),
(21, 4, 2, 6, 9, 1021, 7110.00),
(22, 1, 15, 10, 9, 1022, 10697.00),
(23, 6, 1, 2, 9, 1023, 9235.00),
(24, 5, 17, 1, 10, 1024, 9318.00),
(25, 1, 13, 7, 8, 1025, 11983.00),
(26, 5, 8, 15, 5, 1026, 5567.00),
(27, 3, 40, 5, 10, 1027, 14602.00),
(28, 1, 11, 9, 10, 1028, 14197.00),
(29, 1, 26, 11, 3, 1029, 11377.00),
(30, 2, 31, 9, 6, 1030, 4275.00),
(31, 1, 6, 9, 7, 1031, 9871.00),
(32, 6, 23, 12, 8, 1032, 9374.00),
(33, 2, 7, 5, 7, 1033, 11917.00),
(34, 5, 35, 12, 8, 1034, 7602.00),
(35, 2, 19, 6, 7, 1035, 9545.00),
(36, 3, 34, 7, 10, 1036, 7831.00),
(37, 5, 12, 12, 3, 1037, 6813.00),
(38, 1, 15, 2, 1, 1038, 12060.00),
(39, 1, 19, 3, 2, 1039, 6573.00),
(40, 1, 13, 15, 7, 1040, 10051.00);

-- funcionario_email
INSERT INTO funcionario_email (id_email, id_funcionario) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30),
(31, 31),
(32, 32),
(33, 33),
(34, 34),
(35, 35),
(36, 36),
(37, 37),
(38, 38),
(39, 39),
(40, 40);

-- funcionario_telefone
INSERT INTO funcionario_telefone (id_telefone, id_funcionario) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5),
(6, 6),
(7, 7),
(8, 8),
(9, 9),
(10, 10),
(11, 11),
(12, 12),
(13, 13),
(14, 14),
(15, 15),
(16, 16),
(17, 17),
(18, 18),
(19, 19),
(20, 20),
(21, 21),
(22, 22),
(23, 23),
(24, 24),
(25, 25),
(26, 26),
(27, 27),
(28, 28),
(29, 29),
(30, 30),
(31, 31),
(32, 32),
(33, 33),
(34, 34),
(35, 35),
(36, 36),
(37, 37),
(38, 38),
(39, 39),
(40, 40);

-- projeto
INSERT INTO projeto (
id,
id_cliente,
id_equipe_desenvolvimento,
id_equipe_montagem,
id_status,
descricao,
url_projeto,
url_orcamento,
data_aprovacao,
data_inicio,
data_previsao_termino,
data_montagem,
data_termino
) VALUES
(
1,
28,
2,
6,
1,
'Projeto corporativo 1',
'https://empresa1.com/projeto',
'https://empresa1.com/orcamento',
'2026-01-02',
'2026-01-07',
'2026-05-07',
NULL,
NULL
),
(
2,
20,
1,
6,
4,
'Projeto corporativo 2',
'https://empresa2.com/projeto',
'https://empresa2.com/orcamento',
'2026-01-03',
'2026-01-08',
'2026-05-08',
NULL,
NULL
),
(
3,
26,
1,
6,
2,
'Projeto corporativo 3',
'https://empresa3.com/projeto',
'https://empresa3.com/orcamento',
'2026-01-04',
'2026-01-09',
'2026-05-09',
NULL,
NULL
),
(
4,
29,
2,
6,
1,
'Projeto corporativo 4',
'https://empresa4.com/projeto',
'https://empresa4.com/orcamento',
'2026-01-05',
'2026-01-10',
'2026-05-10',
NULL,
NULL
),
(
5,
22,
3,
6,
4,
'Projeto corporativo 5',
'https://empresa5.com/projeto',
'https://empresa5.com/orcamento',
'2026-01-06',
'2026-01-11',
'2026-05-11',
NULL,
NULL
),
(
6,
27,
3,
6,
1,
'Projeto corporativo 6',
'https://empresa6.com/projeto',
'https://empresa6.com/orcamento',
'2026-01-07',
'2026-01-12',
'2026-05-12',
NULL,
NULL
),
(
7,
29,
2,
6,
5,
'Projeto corporativo 7',
'https://empresa7.com/projeto',
'https://empresa7.com/orcamento',
'2026-01-08',
'2026-01-13',
'2026-05-13',
NULL,
NULL
),
(
8,
29,
2,
6,
2,
'Projeto corporativo 8',
'https://empresa8.com/projeto',
'https://empresa8.com/orcamento',
'2026-01-09',
'2026-01-14',
'2026-05-14',
NULL,
NULL
),
(
9,
16,
1,
6,
2,
'Projeto corporativo 9',
'https://empresa9.com/projeto',
'https://empresa9.com/orcamento',
'2026-01-10',
'2026-01-15',
'2026-05-15',
NULL,
NULL
),
(
10,
6,
1,
6,
2,
'Projeto corporativo 10',
'https://empresa10.com/projeto',
'https://empresa10.com/orcamento',
'2026-01-11',
'2026-01-16',
'2026-05-16',
NULL,
NULL
),
(
11,
18,
2,
6,
4,
'Projeto corporativo 11',
'https://empresa11.com/projeto',
'https://empresa11.com/orcamento',
'2026-01-12',
'2026-01-17',
'2026-05-17',
NULL,
NULL
),
(
12,
23,
1,
6,
2,
'Projeto corporativo 12',
'https://empresa12.com/projeto',
'https://empresa12.com/orcamento',
'2026-01-13',
'2026-01-18',
'2026-05-18',
NULL,
NULL
),
(
13,
14,
2,
6,
1,
'Projeto corporativo 13',
'https://empresa13.com/projeto',
'https://empresa13.com/orcamento',
'2026-01-14',
'2026-01-19',
'2026-05-19',
NULL,
NULL
),
(
14,
5,
3,
6,
4,
'Projeto corporativo 14',
'https://empresa14.com/projeto',
'https://empresa14.com/orcamento',
'2026-01-15',
'2026-01-20',
'2026-05-20',
NULL,
NULL
),
(
15,
6,
3,
6,
1,
'Projeto corporativo 15',
'https://empresa15.com/projeto',
'https://empresa15.com/orcamento',
'2026-01-16',
'2026-01-21',
'2026-05-21',
NULL,
NULL
),
(
16,
20,
3,
6,
5,
'Projeto corporativo 16',
'https://empresa16.com/projeto',
'https://empresa16.com/orcamento',
'2026-01-17',
'2026-01-22',
'2026-05-22',
NULL,
NULL
),
(
17,
29,
2,
6,
4,
'Projeto corporativo 17',
'https://empresa17.com/projeto',
'https://empresa17.com/orcamento',
'2026-01-18',
'2026-01-23',
'2026-05-23',
NULL,
NULL
),
(
18,
6,
1,
6,
5,
'Projeto corporativo 18',
'https://empresa18.com/projeto',
'https://empresa18.com/orcamento',
'2026-01-19',
'2026-01-24',
'2026-05-24',
NULL,
NULL
),
(
19,
19,
1,
6,
2,
'Projeto corporativo 19',
'https://empresa19.com/projeto',
'https://empresa19.com/orcamento',
'2026-01-20',
'2026-01-25',
'2026-05-25',
NULL,
NULL
),
(
20,
23,
1,
6,
4,
'Projeto corporativo 20',
'https://empresa20.com/projeto',
'https://empresa20.com/orcamento',
'2026-01-21',
'2026-01-26',
'2026-05-26',
NULL,
NULL
),
(
21,
5,
2,
6,
2,
'Projeto corporativo 21',
'https://empresa21.com/projeto',
'https://empresa21.com/orcamento',
'2026-01-22',
'2026-01-27',
'2026-05-27',
NULL,
NULL
),
(
22,
19,
2,
6,
1,
'Projeto corporativo 22',
'https://empresa22.com/projeto',
'https://empresa22.com/orcamento',
'2026-01-23',
'2026-01-28',
'2026-05-28',
NULL,
NULL
),
(
23,
20,
3,
6,
3,
'Projeto corporativo 23',
'https://empresa23.com/projeto',
'https://empresa23.com/orcamento',
'2026-01-24',
'2026-01-29',
'2026-05-29',
NULL,
NULL
),
(
24,
10,
2,
6,
2,
'Projeto corporativo 24',
'https://empresa24.com/projeto',
'https://empresa24.com/orcamento',
'2026-01-25',
'2026-01-30',
'2026-05-30',
NULL,
NULL
),
(
25,
2,
2,
6,
3,
'Projeto corporativo 25',
'https://empresa25.com/projeto',
'https://empresa25.com/orcamento',
'2026-01-26',
'2026-01-31',
'2026-05-31',
NULL,
NULL
),
(
26,
9,
2,
6,
4,
'Projeto corporativo 26',
'https://empresa26.com/projeto',
'https://empresa26.com/orcamento',
'2026-01-27',
'2026-02-01',
'2026-06-01',
NULL,
NULL
),
(
27,
8,
1,
6,
1,
'Projeto corporativo 27',
'https://empresa27.com/projeto',
'https://empresa27.com/orcamento',
'2026-01-28',
'2026-02-02',
'2026-06-02',
NULL,
NULL
),
(
28,
17,
2,
6,
2,
'Projeto corporativo 28',
'https://empresa28.com/projeto',
'https://empresa28.com/orcamento',
'2026-01-29',
'2026-02-03',
'2026-06-03',
NULL,
NULL
),
(
29,
21,
3,
6,
4,
'Projeto corporativo 29',
'https://empresa29.com/projeto',
'https://empresa29.com/orcamento',
'2026-01-30',
'2026-02-04',
'2026-06-04',
NULL,
NULL
),
(
30,
26,
2,
6,
5,
'Projeto corporativo 30',
'https://empresa30.com/projeto',
'https://empresa30.com/orcamento',
'2026-01-31',
'2026-02-05',
'2026-06-05',
NULL,
NULL
),
(
31,
26,
3,
6,
5,
'Projeto corporativo 31',
'https://empresa31.com/projeto',
'https://empresa31.com/orcamento',
'2026-02-01',
'2026-02-06',
'2026-06-06',
NULL,
NULL
),
(
32,
23,
1,
6,
1,
'Projeto corporativo 32',
'https://empresa32.com/projeto',
'https://empresa32.com/orcamento',
'2026-02-02',
'2026-02-07',
'2026-06-07',
NULL,
NULL
),
(
33,
9,
2,
6,
1,
'Projeto corporativo 33',
'https://empresa33.com/projeto',
'https://empresa33.com/orcamento',
'2026-02-03',
'2026-02-08',
'2026-06-08',
NULL,
NULL
),
(
34,
12,
3,
6,
4,
'Projeto corporativo 34',
'https://empresa34.com/projeto',
'https://empresa34.com/orcamento',
'2026-02-04',
'2026-02-09',
'2026-06-09',
NULL,
NULL
),
(
35,
13,
3,
6,
5,
'Projeto corporativo 35',
'https://empresa35.com/projeto',
'https://empresa35.com/orcamento',
'2026-02-05',
'2026-02-10',
'2026-06-10',
NULL,
NULL
),
(
36,
23,
2,
6,
5,
'Projeto corporativo 36',
'https://empresa36.com/projeto',
'https://empresa36.com/orcamento',
'2026-02-06',
'2026-02-11',
'2026-06-11',
NULL,
NULL
),
(
37,
28,
1,
6,
5,
'Projeto corporativo 37',
'https://empresa37.com/projeto',
'https://empresa37.com/orcamento',
'2026-02-07',
'2026-02-12',
'2026-06-12',
NULL,
NULL
),
(
38,
21,
3,
6,
4,
'Projeto corporativo 38',
'https://empresa38.com/projeto',
'https://empresa38.com/orcamento',
'2026-02-08',
'2026-02-13',
'2026-06-13',
NULL,
NULL
),
(
39,
23,
2,
6,
1,
'Projeto corporativo 39',
'https://empresa39.com/projeto',
'https://empresa39.com/orcamento',
'2026-02-09',
'2026-02-14',
'2026-06-14',
NULL,
NULL
),
(
40,
9,
2,
6,
4,
'Projeto corporativo 40',
'https://empresa40.com/projeto',
'https://empresa40.com/orcamento',
'2026-02-10',
'2026-02-15',
'2026-06-15',
NULL,
NULL
),
(
41,
7,
3,
6,
5,
'Projeto corporativo 41',
'https://empresa41.com/projeto',
'https://empresa41.com/orcamento',
'2026-02-11',
'2026-02-16',
'2026-06-16',
NULL,
NULL
),
(
42,
21,
3,
6,
4,
'Projeto corporativo 42',
'https://empresa42.com/projeto',
'https://empresa42.com/orcamento',
'2026-02-12',
'2026-02-17',
'2026-06-17',
NULL,
NULL
),
(
43,
28,
1,
6,
5,
'Projeto corporativo 43',
'https://empresa43.com/projeto',
'https://empresa43.com/orcamento',
'2026-02-13',
'2026-02-18',
'2026-06-18',
NULL,
NULL
),
(
44,
22,
2,
6,
1,
'Projeto corporativo 44',
'https://empresa44.com/projeto',
'https://empresa44.com/orcamento',
'2026-02-14',
'2026-02-19',
'2026-06-19',
NULL,
NULL
),
(
45,
19,
1,
6,
3,
'Projeto corporativo 45',
'https://empresa45.com/projeto',
'https://empresa45.com/orcamento',
'2026-02-15',
'2026-02-20',
'2026-06-20',
NULL,
NULL
),
(
46,
17,
3,
6,
5,
'Projeto corporativo 46',
'https://empresa46.com/projeto',
'https://empresa46.com/orcamento',
'2026-02-16',
'2026-02-21',
'2026-06-21',
NULL,
NULL
),
(
47,
1,
2,
6,
4,
'Projeto corporativo 47',
'https://empresa47.com/projeto',
'https://empresa47.com/orcamento',
'2026-02-17',
'2026-02-22',
'2026-06-22',
NULL,
NULL
),
(
48,
20,
3,
6,
3,
'Projeto corporativo 48',
'https://empresa48.com/projeto',
'https://empresa48.com/orcamento',
'2026-02-18',
'2026-02-23',
'2026-06-23',
NULL,
NULL
),
(
49,
19,
3,
6,
4,
'Projeto corporativo 49',
'https://empresa49.com/projeto',
'https://empresa49.com/orcamento',
'2026-02-19',
'2026-02-24',
'2026-06-24',
NULL,
NULL
),
(
50,
22,
2,
6,
3,
'Projeto corporativo 50',
'https://empresa50.com/projeto',
'https://empresa50.com/orcamento',
'2026-02-20',
'2026-02-25',
'2026-06-25',
NULL,
NULL
);

-- Consulta que mostre: equipe quantidade de funcionarios media salarial, maior salario e menor salario.
SELECT 
    e.titulo AS equipe,
    COUNT(f.id) AS quantidade_funcionarios,
    ROUND(AVG(f.salario), 2) AS media_salarial,
    MAX(f.salario) AS maior_salario,
    MIN(f.salario) AS menor_salario
FROM 
    funcionario f
INNER JOIN 
    equipe e ON f.id_equipe = e.id
GROUP BY 
    e.id, e.titulo
HAVING 
    AVG(f.salario) > (SELECT AVG(salario) FROM funcionario)
ORDER BY 
    media_salarial DESC;
    
    -- Contrua uma view com o nome vw_clientes_formatado.
CREATE OR REPLACE VIEW vw_clientes_formatado AS
SELECT 
    UPPER(c.nome) AS nome_cliente,
    cid.nome AS cidade,
    est.uf AS estado,
    CONCAT(e.logradouro, ', ', e.numero, ' - ', e.bairro, ' - ', e.complemento, ' - CEP: ', e.cep) AS endereco_completo
FROM 
    cliente c
INNER JOIN 
    endereco e ON c.id_endereco = e.id
INNER JOIN 
    cidade cid ON e.id_cidade = cid.id
INNER JOIN 
    estado est ON cid.id_estado = est.id;
SELECT * FROM vw_clientes_formatado;

-- Crie uma consulta que mostre nome do cliente , nome do cliente invertido e tamanho do nome.
SELECT 
    nome AS nome_cliente,
    REVERSE(nome) AS nome_invertido,
    LENGTH(nome) AS tamanho_nome
FROM 
    cliente
ORDER BY 
    tamanho_nome DESC;
    
    -- Construa uma view com o nome do vw_total_funcionarios_cargos.
CREATE OR REPLACE VIEW vw_total_funcionarios_cargos AS
SELECT 
    c.nome AS cargo,
    COUNT(f.id) AS quantidade_funcionarios,
    AVG(f.salario) AS media_salarial
FROM 
    funcionario f
INNER JOIN 
    cargo c ON f.id_cargo = c.id
GROUP BY 
    c.id, c.nome;
    SELECT * FROM vw_total_funcionarios_cargos;