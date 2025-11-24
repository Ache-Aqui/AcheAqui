-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 24/11/2025 às 09:25
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `ecommerce_utilidades`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `carrinho`
--

CREATE TABLE `carrinho` (
  `id_carrinho` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `data_atualizacao` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `carrinho`
--

INSERT INTO `carrinho` (`id_carrinho`, `id_cliente`, `data_atualizacao`) VALUES
(1, 1, '2025-11-23 00:41:46'),
(2, 2, '2025-11-23 00:41:46'),
(3, 3, '2025-11-23 00:41:46'),
(4, 4, '2025-11-23 00:41:46'),
(5, 5, '2025-11-23 00:41:46'),
(6, 6, '2025-11-23 00:41:46'),
(7, 7, '2025-11-23 00:41:46'),
(8, 8, '2025-11-23 00:41:46'),
(9, 9, '2025-11-23 00:41:46'),
(10, 10, '2025-11-23 00:41:46'),
(11, 11, '2025-11-23 00:41:46'),
(12, 12, '2025-11-23 00:41:46'),
(13, 13, '2025-11-23 00:41:46'),
(14, 14, '2025-11-23 00:41:46'),
(15, 15, '2025-11-23 00:41:46'),
(16, 16, '2025-11-23 00:41:46'),
(17, 17, '2025-11-23 00:41:46'),
(18, 18, '2025-11-23 00:41:46'),
(19, 19, '2025-11-23 00:41:46'),
(20, 20, '2025-11-23 00:41:46'),
(21, 21, '2025-11-23 00:41:46'),
(22, 22, '2025-11-23 00:41:46'),
(23, 23, '2025-11-23 00:41:46'),
(24, 24, '2025-11-23 00:41:46'),
(25, 25, '2025-11-23 00:41:46'),
(26, 26, '2025-11-23 00:41:46'),
(27, 27, '2025-11-23 00:41:46'),
(28, 28, '2025-11-23 00:41:46'),
(29, 29, '2025-11-23 00:41:46'),
(30, 30, '2025-11-23 00:41:46'),
(31, 31, '2025-11-23 00:41:46'),
(32, 32, '2025-11-23 00:41:46'),
(33, 33, '2025-11-23 00:41:46'),
(34, 34, '2025-11-23 00:41:46'),
(35, 35, '2025-11-23 00:41:46'),
(36, 36, '2025-11-23 00:41:46'),
(37, 37, '2025-11-23 00:41:46'),
(38, 38, '2025-11-23 00:41:46'),
(39, 39, '2025-11-23 00:41:46'),
(40, 40, '2025-11-23 00:41:46'),
(41, 41, '2025-11-23 00:41:46'),
(42, 42, '2025-11-23 00:41:46'),
(43, 43, '2025-11-23 00:41:46'),
(44, 44, '2025-11-23 00:41:46'),
(45, 45, '2025-11-23 00:41:46'),
(46, 46, '2025-11-23 00:41:46'),
(47, 47, '2025-11-23 00:41:46'),
(48, 48, '2025-11-23 00:41:46'),
(49, 49, '2025-11-23 00:41:46'),
(50, 50, '2025-11-23 00:41:46'),
(51, 51, '2025-11-23 00:41:46'),
(52, 52, '2025-11-23 00:41:46'),
(53, 53, '2025-11-23 00:41:46'),
(54, 54, '2025-11-23 00:41:46'),
(55, 55, '2025-11-23 00:41:46'),
(56, 56, '2025-11-23 00:41:46'),
(57, 57, '2025-11-23 00:41:46'),
(58, 58, '2025-11-23 00:41:46'),
(59, 59, '2025-11-23 00:41:46'),
(60, 60, '2025-11-23 00:41:46'),
(61, 61, '2025-11-23 00:41:46'),
(62, 62, '2025-11-23 00:41:46'),
(63, 63, '2025-11-23 00:41:46'),
(64, 64, '2025-11-23 00:41:46'),
(65, 65, '2025-11-23 00:41:46'),
(66, 66, '2025-11-23 00:41:46'),
(67, 67, '2025-11-23 00:41:46'),
(68, 68, '2025-11-23 00:41:46'),
(69, 69, '2025-11-23 00:41:46'),
(70, 70, '2025-11-23 00:41:46'),
(71, 71, '2025-11-23 00:41:46'),
(72, 72, '2025-11-23 00:41:46'),
(73, 73, '2025-11-23 00:41:46'),
(74, 74, '2025-11-23 00:41:46'),
(75, 75, '2025-11-23 00:41:46'),
(76, 76, '2025-11-23 00:41:46'),
(77, 77, '2025-11-23 00:41:46'),
(78, 78, '2025-11-23 00:41:46'),
(79, 79, '2025-11-23 00:41:46'),
(80, 80, '2025-11-23 00:41:46'),
(81, 81, '2025-11-23 00:41:46'),
(82, 82, '2025-11-23 00:41:46'),
(83, 83, '2025-11-23 00:41:46'),
(84, 84, '2025-11-23 00:41:46'),
(85, 85, '2025-11-23 00:41:46'),
(86, 86, '2025-11-23 00:41:46'),
(87, 87, '2025-11-23 00:41:46'),
(88, 88, '2025-11-23 00:41:46'),
(89, 89, '2025-11-23 00:41:46'),
(90, 90, '2025-11-23 00:41:46'),
(91, 91, '2025-11-23 00:41:46'),
(92, 92, '2025-11-23 00:41:46'),
(93, 93, '2025-11-23 00:41:46'),
(94, 94, '2025-11-23 00:41:46'),
(95, 95, '2025-11-23 00:41:46'),
(96, 96, '2025-11-23 00:41:46'),
(97, 97, '2025-11-23 00:41:46'),
(98, 98, '2025-11-23 00:41:46'),
(99, 99, '2025-11-23 00:41:46'),
(100, 100, '2025-11-23 00:41:46'),
(101, 105, '2025-11-23 23:52:14');

-- --------------------------------------------------------

--
-- Estrutura para tabela `categoria`
--

CREATE TABLE `categoria` (
  `id_categoria` int(11) NOT NULL,
  `nome_categoria` varchar(50) NOT NULL,
  `descricao` text DEFAULT NULL,
  `data_criacao` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `categoria`
--

INSERT INTO `categoria` (`id_categoria`, `nome_categoria`, `descricao`, `data_criacao`) VALUES
(1, 'Casa e Limpeza', 'Produtos para limpeza doméstica', NULL),
(2, 'Cozinha', 'Utensílios e acessórios para cozinha', NULL),
(3, 'Ferramentas e Organização', 'Ferramentas e produtos de organização', NULL),
(4, 'Tecnologia', 'Acessórios tecnológicos e eletrônicos', NULL),
(5, 'Banheiro', 'Produtos para banheiro e higiene', NULL),
(6, 'Lavanderia', 'Produtos para cuidado com roupas', NULL),
(7, 'Sala e Escritório', 'Material para escritório e organização', NULL),
(8, 'Quarto', 'Produtos para organização do quarto', NULL),
(9, 'Viagem', 'Acessórios para viagens', NULL),
(10, 'Pets', 'Produtos para animais de estimação', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `cliente`
--

CREATE TABLE `cliente` (
  `id_cliente` int(11) NOT NULL,
  `nome_completo` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `telefone` varchar(20) DEFAULT NULL,
  `endereco` text DEFAULT NULL,
  `data_cadastro` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `cliente`
--

INSERT INTO `cliente` (`id_cliente`, `nome_completo`, `email`, `senha`, `telefone`, `endereco`, `data_cadastro`) VALUES
(1, 'Ana Silva', 'ana.silva@email.com', 'senha123', '(11) 9999-8888', 'Rua das Flores, 123 - São Paulo, SP', '2025-11-23 00:40:13'),
(2, 'Carlos Oliveira', 'carlos.oliveira@email.com', 'senha456', '(11) 8888-7777', 'Avenida Paulista, 456 - São Paulo, SP', '2025-11-23 00:40:13'),
(3, 'Mariana Santos', 'mariana.santos@email.com', 'senha789', '(21) 7777-6666', 'Rua do Catete, 789 - Rio de Janeiro, RJ', '2025-11-23 00:40:13'),
(4, 'Pedro Costa', 'pedro.costa@email.com', 'senha101', '(21) 6666-5555', 'Copacabana, 101 - Rio de Janeiro, RJ', '2025-11-23 00:40:13'),
(5, 'Juliana Pereira', 'juliana.pereira@email.com', 'senha202', '(31) 5555-4444', 'Rua da Bahia, 202 - Belo Horizonte, MG', '2025-11-23 00:40:13'),
(6, 'Ricardo Almeida', 'ricardo.almeida@email.com', 'senha303', '(31) 4444-3333', 'Savassi, 303 - Belo Horizonte, MG', '2025-11-23 00:40:13'),
(7, 'Fernanda Lima', 'fernanda.lima@email.com', 'senha404', '(41) 3333-2222', 'Batel, 404 - Curitiba, PR', '2025-11-23 00:40:13'),
(8, 'Roberto Souza', 'roberto.souza@email.com', 'senha505', '(41) 2222-1111', 'Centro, 505 - Curitiba, PR', '2025-11-23 00:40:13'),
(9, 'Patrícia Rocha', 'patricia.rocha@email.com', 'senha606', '(51) 1111-0000', 'Moinhos de Vento, 606 - Porto Alegre, RS', '2025-11-23 00:40:13'),
(10, 'Daniel Martins', 'daniel.martins@email.com', 'senha707', '(51) 9999-8888', 'Centro Histórico, 707 - Porto Alegre, RS', '2025-11-23 00:40:13'),
(11, 'Amanda Ferreira', 'amanda.ferreira@email.com', 'senha808', '(61) 8888-7777', 'Asa Sul, 808 - Brasília, DF', '2025-11-23 00:40:13'),
(12, 'Bruno Carvalho', 'bruno.carvalho@email.com', 'senha909', '(61) 7777-6666', 'Asa Norte, 909 - Brasília, DF', '2025-11-23 00:40:13'),
(13, 'Larissa Nunes', 'larissa.nunes@email.com', 'senha010', '(71) 6666-5555', 'Barra, 1010 - Salvador, BA', '2025-11-23 00:40:13'),
(14, 'Eduardo Barbosa', 'eduardo.barbosa@email.com', 'senha111', '(71) 5555-4444', 'Pituba, 1111 - Salvador, BA', '2025-11-23 00:40:13'),
(15, 'Camila Dias', 'camila.dias@email.com', 'senha212', '(81) 4444-3333', 'Boa Viagem, 1212 - Recife, PE', '2025-11-23 00:40:13'),
(16, 'Felipe Rodrigues', 'felipe.rodrigues@email.com', 'senha313', '(81) 3333-2222', 'Casa Forte, 1313 - Recife, PE', '2025-11-23 00:40:13'),
(17, 'Tatiane Monteiro', 'tatiane.monteiro@email.com', 'senha414', '(85) 2222-1111', 'Meireles, 1414 - Fortaleza, CE', '2025-11-23 00:40:13'),
(18, 'Gustavo Lopes', 'gustavo.lopes@email.com', 'senha515', '(85) 1111-0000', 'Aldeota, 1515 - Fortaleza, CE', '2025-11-23 00:40:13'),
(19, 'Vanessa Correia', 'vanessa.correia@email.com', 'senha616', '(48) 9999-8888', 'Centro, 1616 - Florianópolis, SC', '2025-11-23 00:40:13'),
(20, 'Rafael Pinto', 'rafael.pinto@email.com', 'senha717', '(48) 8888-7777', 'Trindade, 1717 - Florianópolis, SC', '2025-11-23 00:40:13'),
(21, 'Isabela Cardoso', 'isabela.cardoso@email.com', 'senha818', '(27) 7777-6666', 'Praia do Canto, 1818 - Vitória, ES', '2025-11-23 00:40:13'),
(22, 'Marcos Araújo', 'marcos.araújo@email.com', 'senha919', '(27) 6666-5555', 'Jardim da Penha, 1919 - Vitória, ES', '2025-11-23 00:40:13'),
(23, 'Laura Moreira', 'laura.moreira@email.com', 'senha020', '(62) 5555-4444', 'Setor Bueno, 2020 - Goiânia, GO', '2025-11-23 00:40:13'),
(24, 'Thiago Castro', 'thiago.castro@email.com', 'senha121', '(62) 4444-3333', 'Jardim Goiás, 2121 - Goiânia, GO', '2025-11-23 00:40:13'),
(25, 'Beatriz Gonçalves', 'beatriz.gonçalves@email.com', 'senha222', '(98) 3333-2222', 'Renascença, 2222 - São Luís, MA', '2025-11-23 00:40:13'),
(26, 'Vinícius Ribeiro', 'vinicius.ribeiro@email.com', 'senha323', '(98) 2222-1111', 'Ponta do Farol, 2323 - São Luís, MA', '2025-11-23 00:40:13'),
(27, 'Cristina Alves', 'cristina.alves@email.com', 'senha424', '(91) 1111-0000', 'Nazaré, 2424 - Belém, PA', '2025-11-23 00:40:13'),
(28, 'Sérgio Moura', 'sergio.moura@email.com', 'senha525', '(91) 9999-8888', 'Batista Campos, 2525 - Belém, PA', '2025-11-23 00:40:13'),
(29, 'Natália Teixeira', 'natalia.teixeira@email.com', 'senha626', '(95) 8888-7777', 'Centro, 2626 - Boa Vista, RR', '2025-11-23 00:40:13'),
(30, 'Leonardo Medeiros', 'leonardo.medeiros@email.com', 'senha727', '(95) 7777-6666', 'Caçari, 2727 - Boa Vista, RR', '2025-11-23 00:40:13'),
(31, 'Priscila Freitas', 'priscila.freitas@email.com', 'senha828', '(96) 6666-5555', 'Central, 2828 - Macapá, AP', '2025-11-23 00:40:13'),
(32, 'Alexandre Campos', 'alexandre.campos@email.com', 'senha929', '(96) 5555-4444', 'Buritizal, 2929 - Macapá, AP', '2025-11-23 00:40:13'),
(33, 'Renata Duarte', 'renata.duarte@email.com', 'senha030', '(92) 4444-3333', 'Centro, 3030 - Manaus, AM', '2025-11-23 00:40:13'),
(34, 'Diego Fonseca', 'diego.fonseca@email.com', 'senha131', '(92) 3333-2222', 'Parque 10, 3131 - Manaus, AM', '2025-11-23 00:40:13'),
(35, 'Mônica Rios', 'monica.rios@email.com', 'senha232', '(69) 2222-1111', 'Centro, 3232 - Porto Velho, RO', '2025-11-23 00:40:13'),
(36, 'André Pires', 'andre.pires@email.com', 'senha333', '(69) 1111-0000', 'Nova Porto Velho, 3333 - Porto Velho, RO', '2025-11-23 00:40:13'),
(37, 'Simone Tavares', 'simone.tavares@email.com', 'senha434', '(68) 9999-8888', 'Centro, 3434 - Rio Branco, AC', '2025-11-23 00:40:13'),
(38, 'Paulo Miranda', 'paulo.miranda@email.com', 'senha535', '(68) 8888-7777', 'Bosque, 3535 - Rio Branco, AC', '2025-11-23 00:40:13'),
(39, 'Elaine Brito', 'elaine.brito@email.com', 'senha636', '(97) 7777-6666', 'Centro, 3636 - Palmas, TO', '2025-11-23 00:40:13'),
(40, 'Maurício Vasconcelos', 'mauricio.vasconcelos@email.com', 'senha737', '(97) 6666-5555', 'Plano Diretor Norte, 3737 - Palmas, TO', '2025-11-23 00:40:13'),
(41, 'Luciana Peixoto', 'luciana.peixoto@email.com', 'senha838', '(86) 5555-4444', 'Centro, 3838 - Teresina, PI', '2025-11-23 00:40:13'),
(42, 'Rodrigo Farias', 'rodrigo.farias@email.com', 'senha939', '(86) 4444-3333', 'Noivos, 3939 - Teresina, PI', '2025-11-23 00:40:13'),
(43, 'Alice Mello', 'alice.mello@email.com', 'senha040', '(79) 3333-2222', 'Centro, 4040 - Aracaju, SE', '2025-11-23 00:40:13'),
(44, 'Igor Santana', 'igor.santana@email.com', 'senha141', '(79) 2222-1111', 'Atalaia, 4141 - Aracaju, SE', '2025-11-23 00:40:13'),
(45, 'Yasmin Barros', 'yasmin.barros@email.com', 'senha242', '(84) 1111-0000', 'Tirol, 4242 - Natal, RN', '2025-11-23 00:40:13'),
(46, 'Kaique Nascimento', 'kaique.nascimento@email.com', 'senha343', '(84) 9999-8888', 'Ponta Negra, 4343 - Natal, RN', '2025-11-23 00:40:13'),
(47, 'Bianca Assis', 'bianca.assis@email.com', 'senha444', '(83) 8888-7777', 'Centro, 4444 - João Pessoa, PB', '2025-11-23 00:40:13'),
(48, 'Renan Pereira', 'renan.pereira@email.com', 'senha545', '(83) 7777-6666', 'Tambiá, 4545 - João Pessoa, PB', '2025-11-23 00:40:13'),
(49, 'Carolina Faria', 'carolina.faria@email.com', 'senha646', '(82) 6666-5555', 'Jatiúca, 4646 - Maceió, AL', '2025-11-23 00:40:13'),
(50, 'Otávio Machado', 'otavio.machado@email.com', 'senha747', '(82) 5555-4444', 'Ponta Verde, 4747 - Maceió, AL', '2025-11-23 00:40:13'),
(51, 'Daniela Abreu', 'daniela.abreu@email.com', 'senha848', '(88) 4444-3333', 'Centro, 4848 - Fortaleza, CE', '2025-11-23 00:40:13'),
(52, 'Lucas Galvão', 'lucas.galvão@email.com', 'senha949', '(88) 3333-2222', 'Benfica, 4949 - Fortaleza, CE', '2025-11-23 00:40:13'),
(53, 'Jéssica Queiroz', 'jessica.queiroz@email.com', 'senha050', '(87) 2222-1111', 'Boa Vista, 5050 - Petrolina, PE', '2025-11-23 00:40:13'),
(54, 'Matheus Bezerra', 'matheus.bezerra@email.com', 'senha151', '(87) 1111-0000', 'Centro, 5151 - Juazeiro, BA', '2025-11-23 00:40:13'),
(55, 'Sabrina Siqueira', 'sabrina.siqueira@email.com', 'senha252', '(75) 9999-8888', 'Centro, 5252 - Feira de Santana, BA', '2025-11-23 00:40:13'),
(56, 'Guilherme Paiva', 'guilherme.paiva@email.com', 'senha353', '(75) 8888-7777', 'Kalilândia, 5353 - Feira de Santana, BA', '2025-11-23 00:40:13'),
(57, 'Lorena Dantas', 'lorena.dantas@email.com', 'senha454', '(74) 7777-6666', 'Centro, 5454 - Juazeiro, BA', '2025-11-23 00:40:13'),
(58, 'Raul Cordeiro', 'raul.cordeiro@email.com', 'senha555', '(74) 6666-5555', 'Jardim Brasil, 5555 - Juazeiro, BA', '2025-11-23 00:40:13'),
(59, 'Tainá Ximenes', 'taina.ximenes@email.com', 'senha656', '(73) 5555-4444', 'Centro, 5656 - Ilhéus, BA', '2025-11-23 00:40:13'),
(60, 'Breno Lira', 'breno.lira@email.com', 'senha757', '(73) 4444-3333', 'Pontal, 5757 - Ilhéus, BA', '2025-11-23 00:40:13'),
(61, 'Aline Falcão', 'aline.falcao@email.com', 'senha858', '(77) 3333-2222', 'Centro, 5858 - Vitória da Conquista, BA', '2025-11-23 00:40:13'),
(62, 'Cauê Maciel', 'caue.maciel@email.com', 'senha959', '(77) 2222-1111', 'Brasil, 5959 - Vitória da Conquista, BA', '2025-11-23 00:40:13'),
(63, 'Stella Prado', 'stella.prado@email.com', 'senha060', '(89) 1111-0000', 'Centro, 6060 - Picos, PI', '2025-11-23 00:40:13'),
(64, 'Enzo Gabriel', 'enzo.gabriel@email.com', 'senha161', '(89) 9999-8888', 'Paraibinha, 6161 - Picos, PI', '2025-11-23 00:40:13'),
(65, 'Melissa Rabelo', 'melissa.rabelo@email.com', 'senha262', '(86) 8888-7777', 'Centro, 6262 - Parnaíba, PI', '2025-11-23 00:40:13'),
(66, 'Ryan Caldeira', 'ryan.caldeira@email.com', 'senha363', '(86) 7777-6666', 'Pindorama, 6363 - Parnaíba, PI', '2025-11-23 00:40:13'),
(67, 'Lívia Veloso', 'livia.veloso@email.com', 'senha464', '(99) 6666-5555', 'Centro, 6464 - Imperatriz, MA', '2025-11-23 00:40:13'),
(68, 'Arthur Maia', 'arthur.maia@email.com', 'senha565', '(99) 5555-4444', 'Parque Amazonas, 6565 - Imperatriz, MA', '2025-11-23 00:40:13'),
(69, 'Mirela Fagundes', 'mirela.fagundes@email.com', 'senha666', '(98) 4444-3333', 'Centro, 6666 - Caxias, MA', '2025-11-23 00:40:13'),
(70, 'Davi Lucca', 'davi.lucca@email.com', 'senha767', '(98) 3333-2222', 'Vila São José, 6767 - Caxias, MA', '2025-11-23 00:40:13'),
(71, 'Helena Noronha', 'helena.noronha@email.com', 'senha868', '(96) 2222-1111', 'Centro, 6868 - Santana, AP', '2025-11-23 00:40:13'),
(72, 'João Miguel', 'joao.miguel@email.com', 'senha969', '(96) 1111-0000', 'Fonte Nova, 6969 - Santana, AP', '2025-11-23 00:40:13'),
(73, 'Clara Bulhões', 'clara.bulhoes@email.com', 'senha070', '(95) 9999-8888', 'Centro, 7070 - Rorainópolis, RR', '2025-11-23 00:40:13'),
(74, 'Luiz Felipe', 'luiz.felipe@email.com', 'senha171', '(95) 8888-7777', 'São Vicente, 7171 - Rorainópolis, RR', '2025-11-23 00:40:13'),
(75, 'Cecília Dinis', 'cecilia.dinis@email.com', 'senha272', '(97) 7777-6666', 'Centro, 7272 - Parintins, AM', '2025-11-23 00:40:13'),
(76, 'Anthony Corte', 'anthony.corte@email.com', 'senha373', '(97) 6666-5555', 'Itaúna, 7373 - Parintins, AM', '2025-11-23 00:40:13'),
(77, 'Lara Eiras', 'lara.eiras@email.com', 'senha474', '(92) 5555-4444', 'Centro, 7474 - Coari, AM', '2025-11-23 00:40:13'),
(78, 'Benjamin Pinho', 'benjamin.pinho@email.com', 'senha575', '(92) 4444-3333', 'Santa Helena, 7575 - Coari, AM', '2025-11-23 00:40:13'),
(79, 'Manuela Salazar', 'manuela.salazar@email.com', 'senha676', '(69) 3333-2222', 'Centro, 7676 - Ji-Paraná, RO', '2025-11-23 00:40:13'),
(80, 'Joaquim Trindade', 'joaquim.trindade@email.com', 'senha777', '(69) 2222-1111', 'Jardim dos Migrantes, 7777 - Ji-Paraná, RO', '2025-11-23 00:40:13'),
(81, 'Antonella Paranhos', 'antonella.paranhos@email.com', 'senha878', '(68) 1111-0000', 'Centro, 7878 - Cruzeiro do Sul, AC', '2025-11-23 00:40:13'),
(82, 'Noah Valente', 'noah.valente@email.com', 'senha979', '(68) 9999-8888', 'Vila Bela, 7979 - Cruzeiro do Sul, AC', '2025-11-23 00:40:13'),
(83, 'Isis Quintanilha', 'isis.quintanilha@email.com', 'senha080', '(63) 8888-7777', 'Centro, 8080 - Gurupi, TO', '2025-11-23 00:40:13'),
(84, 'Derek Sampaio', 'derek.sampaio@email.com', 'senha181', '(63) 7777-6666', 'Muniz Santana, 8181 - Gurupi, TO', '2025-11-23 00:40:13'),
(85, 'Lavínia Lessa', 'lavinia.lessa@email.com', 'senha282', '(62) 6666-5555', 'Centro, 8282 - Anápolis, GO', '2025-11-23 00:40:13'),
(86, 'Henry Corte', 'henry.corte@email.com', 'senha383', '(62) 5555-4444', 'Jundiaí, 8383 - Anápolis, GO', '2025-11-23 00:40:13'),
(87, 'Maya Telles', 'maya.telles@email.com', 'senha484', '(64) 4444-3333', 'Centro, 8484 - Rio Verde, GO', '2025-11-23 00:40:13'),
(88, 'Luan Varela', 'luan.varela@email.com', 'senha585', '(64) 3333-2222', 'Eldorado, 8585 - Rio Verde, GO', '2025-11-23 00:40:13'),
(89, 'Alícia Góis', 'alicia.gois@email.com', 'senha686', '(67) 2222-1111', 'Centro, 8686 - Campo Grande, MS', '2025-11-23 00:40:13'),
(90, 'Enzo Santos', 'enzo.santos@email.com', 'senha787', '(67) 1111-0000', 'Jardim dos Estados, 8787 - Campo Grande, MS', '2025-11-23 00:40:13'),
(91, 'Luna Pinheiro', 'luna.pinheiro@email.com', 'senha888', '(65) 9999-8888', 'Centro, 8888 - Cuiabá, MT', '2025-11-23 00:40:13'),
(92, 'Thales Morgado', 'thales.morgado@email.com', 'senha989', '(65) 8888-7777', 'Araés, 8989 - Cuiabá, MT', '2025-11-23 00:40:13'),
(93, 'Marina Bicalho', 'marina.bicalho@email.com', 'senha090', '(66) 7777-6666', 'Centro, 9090 - Rondonópolis, MT', '2025-11-23 00:40:13'),
(94, 'Ian Ilha', 'ian.ilha@email.com', 'senha191', '(66) 6666-5555', 'Vila Aurora, 9191 - Rondonópolis, MT', '2025-11-23 00:40:13'),
(95, 'Heloísa Camacho', 'heloisa.camacho@email.com', 'senha292', '(55) 5555-4444', 'Centro, 9292 - Santa Maria, RS', '2025-11-23 00:40:13'),
(96, 'Raí Campos', 'rai.campos@email.com', 'senha393', '(55) 4444-3333', 'Nossa Senhora das Dores, 9393 - Santa Maria, RS', '2025-11-23 00:40:13'),
(97, 'Liz Góes', 'liz.goes@email.com', 'senha494', '(54) 3333-2222', 'Centro, 9494 - Caxias do Sul, RS', '2025-11-23 00:40:13'),
(98, 'Bryan Passos', 'bryan.passos@email.com', 'senha595', '(54) 2222-1111', 'São Pelegrino, 9595 - Caxias do Sul, RS', '2025-11-23 00:40:13'),
(99, 'Nicole Guedes', 'nicole.guedes@email.com', 'senha696', '(53) 1111-0000', 'Centro, 9696 - Pelotas, RS', '2025-11-23 00:40:13'),
(100, 'Dylan Ávila', 'dylan.avila@email.com', 'senha797', '(53) 9999-8888', 'Fragata, 9797 - Pelotas, RS', '2025-11-23 00:40:13'),
(101, 'Rafaela Bento', 'rafaela.bento@email.com', 'senha898', '(47) 8888-7777', 'Centro, 9898 - Joinville, SC', '2025-11-23 00:40:13'),
(102, 'Calebe Anjos', 'calebe.anjos@email.com', 'senha999', '(47) 7777-6666', 'Atiradores, 9999 - Joinville, SC', '2025-11-23 00:40:13'),
(103, 'Letícia Macena', 'leticia.macena@email.com', 'senha000', '(49) 6666-5555', 'Centro, 100 - Chapecó, SC', '2025-11-23 00:40:13'),
(104, 'Tomás Leiria', 'tomas.leiria@email.com', 'senha111', '(49) 5555-4444', 'Presidente Médici, 101 - Chapecó, SC', '2025-11-23 00:40:13'),
(105, 'Patata Ju', 'Lamaspatata@gmail.com', 'patataju', '(11) 91599-5208', 'rua 666', '2025-11-23 23:52:14');

-- --------------------------------------------------------

--
-- Estrutura para tabela `compra`
--

CREATE TABLE `compra` (
  `id_compra` int(11) NOT NULL,
  `id_carrinho` int(11) NOT NULL,
  `data_compra` datetime DEFAULT current_timestamp(),
  `status` enum('pendente','processando','paga','cancelada') DEFAULT 'pendente',
  `forma_pagamento` enum('cartao','pix','boleto') DEFAULT NULL,
  `valor_total` decimal(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `compra`
--

INSERT INTO `compra` (`id_compra`, `id_carrinho`, `data_compra`, `status`, `forma_pagamento`, `valor_total`) VALUES
(1, 1, '2025-11-23 00:42:44', 'paga', 'cartao', 147.50),
(2, 2, '2025-11-23 00:42:44', 'paga', 'pix', 89.90),
(3, 3, '2025-11-23 00:42:44', 'paga', 'boleto', 234.80),
(4, 4, '2025-11-23 00:42:44', 'processando', 'cartao', 67.30),
(5, 5, '2025-11-23 00:42:44', 'paga', 'pix', 156.90),
(6, 6, '2025-11-23 00:42:44', 'paga', 'cartao', 98.40),
(7, 7, '2025-11-23 00:42:44', 'cancelada', 'boleto', 45.60),
(8, 8, '2025-11-23 00:42:44', 'paga', 'pix', 178.20),
(9, 9, '2025-11-23 00:42:44', 'paga', 'cartao', 203.70),
(10, 10, '2025-11-23 00:42:44', 'paga', 'pix', 134.50);

-- --------------------------------------------------------

--
-- Estrutura para tabela `pedido`
--

CREATE TABLE `pedido` (
  `id_pedido` int(11) NOT NULL,
  `id_compra` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `data_pedido` datetime DEFAULT current_timestamp(),
  `status` enum('confirmado','preparando','enviado','entregue','cancelado') DEFAULT 'confirmado',
  `endereco_entrega` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `pedido`
--

INSERT INTO `pedido` (`id_pedido`, `id_compra`, `id_cliente`, `data_pedido`, `status`, `endereco_entrega`) VALUES
(1, 1, 1, '2025-11-23 00:51:04', 'entregue', 'Rua das Flores, 123 - São Paulo, SP'),
(2, 2, 2, '2025-11-23 00:51:04', 'enviado', 'Avenida Paulista, 456 - São Paulo, SP'),
(3, 3, 3, '2025-11-23 00:51:04', 'preparando', 'Rua do Catete, 789 - Rio de Janeiro, RJ'),
(4, 4, 4, '2025-11-23 00:51:04', 'confirmado', 'Copacabana, 101 - Rio de Janeiro, RJ'),
(5, 5, 5, '2025-11-23 00:51:04', 'entregue', 'Rua da Bahia, 202 - Belo Horizonte, MG'),
(6, 6, 6, '2025-11-23 00:51:04', 'enviado', 'Savassi, 303 - Belo Horizonte, MG'),
(7, 7, 7, '2025-11-23 00:51:04', 'cancelado', 'Batel, 404 - Curitiba, PR'),
(8, 8, 8, '2025-11-23 00:51:04', 'preparando', 'Centro, 505 - Curitiba, PR'),
(9, 9, 9, '2025-11-23 00:51:04', 'entregue', 'Moinhos de Vento, 606 - Porto Alegre, RS'),
(10, 10, 10, '2025-11-23 00:51:04', 'enviado', 'Centro Histórico, 707 - Porto Alegre, RS');

-- --------------------------------------------------------

--
-- Estrutura para tabela `produto`
--

CREATE TABLE `produto` (
  `id_produto` int(11) NOT NULL,
  `nome_produto` varchar(200) NOT NULL,
  `descricao` text DEFAULT NULL,
  `preco` decimal(10,2) NOT NULL,
  `estoque` int(11) DEFAULT 0,
  `imagem` varchar(255) DEFAULT NULL,
  `id_categoria` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `produto`
--

INSERT INTO `produto` (`id_produto`, `nome_produto`, `descricao`, `preco`, `estoque`, `imagem`, `id_categoria`) VALUES
(1, 'Vassoura multiuso', 'Leve e resistente, ideal para limpeza diária em pisos frios e superfícies internas e externas', 24.90, 50, NULL, 1),
(2, 'Rodo ajustável', 'Com cabo ergonômico e lâmina flexível, facilita a remoção de água em banheiros, cozinhas e áreas externas', 22.90, 45, NULL, 1),
(3, 'Pá de lixo com cabo longo', 'Permite recolher sujeira sem se abaixar, oferecendo mais conforto durante a limpeza', 19.90, 30, NULL, 1),
(4, 'Pano de microfibra', 'Alta absorção e durabilidade, perfeito para vidros, móveis e superfícies sensíveis', 8.90, 100, NULL, 1),
(5, 'Mop spray', 'Sistema prático com reservatório para facilitar a limpeza sem balde', 69.90, 25, NULL, 1),
(6, 'Balde retrátil', 'Economiza espaço e é ideal para apartamentos pequenos e para levar em viagens', 34.90, 35, NULL, 1),
(7, 'Escova para limpeza de rejunte', 'Cerdas firmes e formato ideal para alcançar frestas e áreas difíceis', 12.90, 40, NULL, 1),
(8, 'Limpador de vidros 2 em 1', 'Equipado com rodo e esponja, facilita a limpeza de vidros e janelas', 29.90, 30, NULL, 1),
(9, 'Esponja mágica', 'Remove manchas difíceis sem esforço, excelente para paredes e superfícies brancas', 5.90, 80, NULL, 1),
(10, 'Dispenser de detergente com esponja', 'Praticidade para lavar louça com apenas um toque para dosar o detergente', 19.90, 35, NULL, 1),
(11, 'Cortador de legumes', 'Facilita o preparo de saladas e refeições com cortes uniformes e rápidos', 29.90, 40, NULL, 2),
(12, 'Descascador 3 em 1', 'Descasca, fatiar e rala diversos alimentos com lâmina afiada e segura', 14.90, 60, NULL, 2),
(13, 'Tesoura de cozinha multifuncional', 'Corta alimentos, abre embalagens e funciona como quebra-nozes', 24.90, 45, NULL, 2),
(14, 'Tábua de corte dobrável', 'Permite cortar e despejar alimentos sem derrubar nada', 27.90, 35, NULL, 2),
(15, 'Kit de medidores', 'Contém colheres e copos medidores essenciais para receitas', 16.90, 50, NULL, 2),
(16, 'Colher com balança digital', 'Mede com precisão ingredientes secos e líquidos', 54.90, 20, NULL, 2),
(17, 'Potes herméticos', 'Mantêm alimentos frescos e organizam a despensa', 49.90, 40, NULL, 2),
(18, 'Suporte para tampas e colheres', 'Evita bagunça durante o preparo das refeições', 19.90, 55, NULL, 2),
(19, 'Funil dobrável de silicone', 'Ocupa pouco espaço e é ideal para transferir líquidos', 9.90, 70, NULL, 2),
(20, 'Formas de silicone para forno', 'Antiaderentes e resistentes a altas temperaturas', 34.90, 30, NULL, 2),
(21, 'Caixa organizadora', 'Ideal para guardar objetos, brinquedos ou materiais de escritório', 29.90, 60, NULL, 3),
(22, 'Etiquetas adesivas', 'Perfeitas para identificar potes, caixas e arquivos', 6.90, 100, NULL, 3),
(23, 'Kit de ferramentas básico', 'Contém itens essenciais para pequenos reparos domésticos', 59.90, 25, NULL, 3),
(24, 'Trena retrátil', 'Compacta e precisa, ideal para medições rápidas', 12.90, 45, NULL, 3),
(25, 'Nível a laser', 'Ferramenta moderna para alinhamento de quadros e prateleiras', 89.90, 15, NULL, 3),
(26, 'Organizador de cabos', 'Evita emaranhados e mantém fios sempre arrumados', 14.90, 65, NULL, 3),
(27, 'Abraçadeiras', 'Multifuncionais, usadas para fixar cabos e organizar objetos', 9.90, 80, NULL, 3),
(28, 'Suporte de parede para ferramentas', 'Mantém ferramentas acessíveis e bem dispostas', 22.90, 35, NULL, 3),
(29, 'Ganchos adesivos', 'Fáceis de instalar, ideais para pendurar utensílios', 7.90, 90, NULL, 3),
(30, 'Porta-chaves magnético', 'Design moderno e funcional para entrada da casa', 24.90, 40, NULL, 3),
(31, 'Suporte para celular articulado', 'Perfeito para vídeos, chamadas e leitura', 29.90, 50, NULL, 4),
(32, 'Hub USB', 'Expande portas USB em computadores e notebooks', 49.90, 30, NULL, 4),
(33, 'Power bank', 'Carregamento portátil para smartphones e gadgets', 89.90, 20, NULL, 4),
(34, 'Cabo USB reforçado', 'Alta durabilidade e compatibilidade universal', 19.90, 70, NULL, 4),
(35, 'Adaptador universal', 'Perfeito para viagens internacionais', 39.90, 25, NULL, 4),
(36, 'Luminária LED recarregável', 'Iluminação eficiente sem necessidade de tomada fixa', 34.90, 35, NULL, 4),
(37, 'Luz de leitura com clip', 'Ideal para livros, notebooks e ambientes escuros', 19.90, 45, NULL, 4),
(38, 'Mini ring light', 'Melhora a iluminação para selfies e gravações', 24.90, 40, NULL, 4),
(39, 'Protetor de cabo', 'Evita que cabos quebrem perto da entrada', 7.90, 85, NULL, 4),
(40, 'Suporte para notebook dobrável', 'Ergonômico, melhora a postura e circulação de ar', 49.90, 25, NULL, 4),
(41, 'Porta-escova de dentes com tampa', 'Protege as escovas contra poeira e bactérias, ideal para uso diário ou viagens', 14.90, 55, NULL, 5),
(42, 'Suporte de papel higiênico', 'Discreto e resistente, mantém o rolo sempre acessível e organizado', 24.90, 40, NULL, 5),
(43, 'Tapete antiderrapante', 'Com ventosas de segurança, evita escorregões no banho', 34.90, 35, NULL, 5),
(44, 'Escova sanitária com suporte', 'Design compacto, cerdas firmes e base higiênica', 19.90, 45, NULL, 5),
(45, 'Ducha higiênica portátil', 'Prática para limpeza rápida, higienização e cuidados pessoais', 29.90, 30, NULL, 5),
(46, 'Dispenser de sabonete líquido', 'Moderno e funcional, evita desperdício e mantém o banheiro organizado', 22.90, 40, NULL, 5),
(47, 'Lixeira com pedal', 'Abertura prática sem usar as mãos, ideal para banheiros pequenos', 34.90, 35, NULL, 5),
(48, 'Organizador de produtos', 'Mantém shampoos, sabonetes e cosméticos bem acomodados', 27.90, 40, NULL, 5),
(49, 'Capa protetora para vaso', 'Higiênica e prática, protege contra respingos e sujeira', 12.90, 60, NULL, 5),
(50, 'Sacos para lixo perfumados', 'Aromatizados e resistentes, reduzem odores no banheiro', 9.90, 80, NULL, 5),
(51, 'Sacos para lavar roupas delicadas', 'Protegem peças sensíveis durante a lavagem na máquina', 14.90, 50, NULL, 6),
(52, 'Prendedores resistentes', 'Duráveis e firmes, ideais para varais internos e externos', 6.90, 100, NULL, 6),
(53, 'Varal portátil', 'Compacto, desmontável e perfeito para pequenos espaços', 49.90, 25, NULL, 6),
(54, 'Removedor de pelos para roupas', 'Elimina fiapos, cabelos e pelos de pets de forma prática', 12.90, 45, NULL, 6),
(55, 'Suporte para ferro de passar', 'Evita quedas e facilita guardar o ferro após o uso', 19.90, 40, NULL, 6),
(56, 'Cesto organizador dobrável', 'Perfeito para armazenar roupas sujas ou limpas', 24.90, 35, NULL, 6),
(57, 'Escova para roupas', 'Remove poeira e sujeira sem danificar tecidos', 9.90, 65, NULL, 6),
(58, 'Saboneteira para lavanderia', 'Ideal para armazenar sabão em barra sem derreter', 11.90, 55, NULL, 6),
(59, 'Medidor de sabão em pó', 'Ajuda a usar a quantidade ideal e evita desperdícios', 8.90, 70, NULL, 6),
(60, 'Bola removedora de fiapos', 'Usada dentro da máquina para capturar fiapos e cabelos', 9.90, 60, NULL, 6),
(61, 'Organizadores de mesa', 'Mantêm canetas, papéis e acessórios sempre arrumados', 29.90, 45, NULL, 7),
(62, 'Suporte para livros', 'Evita que livros tombem e ajuda na organização da estante', 19.90, 50, NULL, 7),
(63, 'Relógio de mesa digital', 'Mostra horário, temperatura e possui alarmes configuráveis', 34.90, 30, NULL, 7),
(64, 'Almofada ergonômica', 'Melhora a postura e reduz dores ao sentar por longos períodos', 49.90, 25, NULL, 7),
(65, 'Porta-controle remoto', 'Mantém todos os controles no mesmo lugar e evita perdas', 24.90, 40, NULL, 7),
(66, 'Quadro organizador', 'Perfeito para recados, lembretes e rotina semanal', 32.90, 35, NULL, 7),
(67, 'Lixeira de escritório', 'Compacta, leve e ideal para papel e pequenos resíduos', 19.90, 55, NULL, 7),
(68, 'Lapiseira e caneta fina', 'Kit prático para escritório, escola ou home office', 12.90, 70, NULL, 7),
(69, 'Bloco de notas adesivas', 'Ótimo para anotar lembretes e colar em superfícies', 7.90, 90, NULL, 7),
(70, 'Suporte para fios', 'Organiza cabos sobre a mesa e impede que fiquem caindo', 9.90, 65, NULL, 7),
(71, 'Luz noturna LED', 'Iluminação suave ideal para quartos de crianças e adultos', 19.90, 50, NULL, 8),
(72, 'Organizador de gaveta', 'Separa meias, roupas íntimas e acessórios', 24.90, 45, NULL, 8),
(73, 'Cabides antideslizantes', 'Evita que roupas escorreguem, mantendo o guarda-roupa organizado', 29.90, 40, NULL, 8),
(74, 'Protetor de colchão', 'Aumenta a durabilidade do colchão e melhora a higiene', 49.90, 30, NULL, 8),
(75, 'Porta-joias', 'Compartimentos especiais para anéis, brincos e colares', 29.90, 35, NULL, 8),
(76, 'Cofre portátil', 'Perfeito para documentos, dinheiro e objetos de valor', 39.90, 25, NULL, 8),
(77, 'Aromatizador de ambientes', 'Perfuma suavemente com fragrâncias agradáveis', 19.90, 40, NULL, 8),
(78, 'Travesseiro de espuma memory foam', 'Se adapta ao formato da cabeça, oferecendo mais conforto', 69.90, 20, NULL, 8),
(79, 'Suporte para roupas', 'Perfeito para deixar peças da semana separadas e acessíveis', 54.90, 25, NULL, 8),
(80, 'Máscara de dormir', 'Confortável e leve, bloqueia totalmente a luz', 12.90, 60, NULL, 8),
(81, 'Garrafinha dobrável', 'Compacta e perfeita para levar em trilhas, passeios e viagens', 19.90, 45, NULL, 9),
(82, 'Kit de frascos para viagem', 'Atende às regras de transporte aéreo e organiza produtos líquidos', 17.90, 50, NULL, 9),
(83, 'Almofada de pescoço', 'Garante conforto em viagens longas', 29.90, 35, NULL, 9),
(84, 'Cadeado TSA', 'Aprovado para viagens internacionais, protege malas e mochilas', 34.90, 30, NULL, 9),
(85, 'Organizador de mala', 'Kits com compartimentos para roupas, acessórios e calçados', 39.90, 25, NULL, 9),
(86, 'Capa de mala', 'Protege contra riscos e facilita identificar a bagagem', 29.90, 35, NULL, 9),
(87, 'Nécessaire impermeável', 'Ideal para produtos de higiene e maquiagem', 24.90, 40, NULL, 9),
(88, 'Balança digital de bagagem', 'Evita taxas extras verificando o peso antes do embarque', 29.90, 30, NULL, 9),
(89, 'Mini-kit de costura', 'Perfeito para emergências durante a viagem', 9.90, 65, NULL, 9),
(90, 'Porta-passaporte', 'Protege documentos e deixa tudo organizado', 19.90, 45, NULL, 9),
(91, 'Bebedouro portátil para pets', 'Ideal para passeios, com sistema de água liberada sob pressão', 24.90, 40, NULL, 10),
(92, 'Escova de remoção de pelos', 'Remove pelos soltos e dá brilho ao pelo do pet', 14.90, 50, NULL, 10),
(93, 'Tapete higiênico', 'Alta absorção, próprio para treinar cães ou manter higiene', 34.90, 30, NULL, 10),
(94, 'Brinquedos básicos', 'Diversas opções para entreter cães e gatos', 9.90, 70, NULL, 10),
(95, 'Cama dobrável', 'Confortável e fácil de transportar', 49.90, 25, NULL, 10),
(96, 'Comedouro antiderrapante', 'Borda reforçada e base que evita escorregões', 19.90, 45, NULL, 10),
(97, 'Coleira ajustável', 'Confortável, resistente e indicada para pets de vários portes', 22.90, 40, NULL, 10),
(98, 'Saquinhos para coleta', 'Biodegradáveis e essenciais para passeios', 7.90, 90, NULL, 10),
(99, 'Bebedouro automático', 'Garante água fresca o dia todo para o pet', 39.90, 30, NULL, 10),
(100, 'Luva removedora de pelos', 'Remove pelos durante o carinho, proporcionando conforto e higiene', 12.90, 55, NULL, 10);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `carrinho`
--
ALTER TABLE `carrinho`
  ADD PRIMARY KEY (`id_carrinho`),
  ADD UNIQUE KEY `id_cliente` (`id_cliente`);

--
-- Índices de tabela `categoria`
--
ALTER TABLE `categoria`
  ADD PRIMARY KEY (`id_categoria`);

--
-- Índices de tabela `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`id_cliente`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Índices de tabela `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `id_carrinho` (`id_carrinho`);

--
-- Índices de tabela `pedido`
--
ALTER TABLE `pedido`
  ADD PRIMARY KEY (`id_pedido`),
  ADD KEY `id_compra` (`id_compra`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Índices de tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`id_produto`),
  ADD KEY `id_categoria` (`id_categoria`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `carrinho`
--
ALTER TABLE `carrinho`
  MODIFY `id_carrinho` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- AUTO_INCREMENT de tabela `categoria`
--
ALTER TABLE `categoria`
  MODIFY `id_categoria` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `cliente`
--
ALTER TABLE `cliente`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=106;

--
-- AUTO_INCREMENT de tabela `compra`
--
ALTER TABLE `compra`
  MODIFY `id_compra` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `pedido`
--
ALTER TABLE `pedido`
  MODIFY `id_pedido` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `id_produto` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `carrinho`
--
ALTER TABLE `carrinho`
  ADD CONSTRAINT `carrinho_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Restrições para tabelas `compra`
--
ALTER TABLE `compra`
  ADD CONSTRAINT `compra_ibfk_1` FOREIGN KEY (`id_carrinho`) REFERENCES `carrinho` (`id_carrinho`);

--
-- Restrições para tabelas `pedido`
--
ALTER TABLE `pedido`
  ADD CONSTRAINT `pedido_ibfk_1` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  ADD CONSTRAINT `pedido_ibfk_2` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`);

--
-- Restrições para tabelas `produto`
--
ALTER TABLE `produto`
  ADD CONSTRAINT `produto_ibfk_1` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
