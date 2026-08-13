-- ============================================================
-- SCRIPT DE SEED / POVOAMENTO DE DADOS (seed.sql)
-- Base de Dados: Wedding Pass
-- ============================================================

USE wedding_pass;

-- Limpeza preventiva de dados para garantir reexecução limpa (Idempotência)
SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE checkin;
TRUNCATE TABLE convite;
TRUNCATE TABLE convidado;
TRUNCATE TABLE mesa;
TRUNCATE TABLE casamento;
TRUNCATE TABLE usuario;
SET FOREIGN_KEY_CHECKS = 1;


-- ------------------------------------------------------------
-- 1. USUÁRIOS (Perfis: admin, organizador, recepcao)
-- As senhas utilizam hash do bcrypt ($2b$10$...)
-- ------------------------------------------------------------
INSERT INTO usuario (id, nome, email, senha_hash, perfil) VALUES
(1, 'Administrador do Sistema', 'admin@weddingpass.com', '$2b$10$e8.u3c0K/Y4H4p2pP2bX/O8V3c8b4H.G9zE1W', 'admin'),
(2, 'Marina Silva (Cerimonial)', 'marina@weddingpass.com', '$2b$10$e8.u3c0K/Y4H4p2pP2bX/O8V3c8b4H.G9zE1W', 'organizador'),
(3, 'Lucas Oliveira (Portaria 1)', 'lucas.recepcao@weddingpass.com', '$2b$10$e8.u3c0K/Y4H4p2pP2bX/O8V3c8b4H.G9zE1W', 'recepcao'),
(4, 'Beatriz Souza (Portaria 2)', 'beatriz.recepcao@weddingpass.com', '$2b$10$e8.u3c0K/Y4H4p2pP2bX/O8V3c8b4H.G9zE1W', 'recepcao');


-- ------------------------------------------------------------
-- 2. CASAMENTO
-- ------------------------------------------------------------
INSERT INTO casamento (id, nome, data_evento, local, capacidade_total) VALUES
(1, 'Júlia & Pedro', '2026-11-21 19:00:00', 'Quinta das Flores - Porto Alegre/RS', 150);


-- ------------------------------------------------------------
-- 3. MESAS
-- ------------------------------------------------------------
INSERT INTO mesa (id, casamento_id, numero, capacidade) VALUES
(1, 1, 1, 8),   -- Mesa 1: Família Noiva (8 lugares)
(2, 1, 2, 6),   -- Mesa 2: Família Noivo (6 lugares - Ficará 100% cheia para testar alerta)
(3, 1, 3, 10),  -- Mesa 3: Padrinhos e Madrinhas (10 lugares)
(4, 1, 4, 8),   -- Mesa 4: Amigos Faculdade (8 lugares)
(5, 1, 5, 10);  -- Mesa 5: Colegas de Trabalho (10 lugares)


-- ------------------------------------------------------------
-- 4. CONVIDADOS (35 registos)
-- ------------------------------------------------------------
INSERT INTO convidado (id, casamento_id, mesa_id, nome, email, telefone, acompanhantes) VALUES
-- Mesa 1: Família Noiva (4 pessoas alocadas)
(1,  1, 1, 'Ana Clara Souza', 'ana.souza@email.com', '51999910001', 1),
(2,  1, 1, 'Carlos Eduardo Souza', 'carlos.souza@email.com', '51999910002', 1),
(3,  1, 1, 'Mariana Souza Dias', 'mariana.dias@email.com', '51999910003', 0),
(4,  1, 1, 'Roberto Souza', 'roberto.souza@email.com', '51999910004', 0),

-- Mesa 2: Família Noivo (6 pessoas alocadas - Lotação Máxima = 100%)
(5,  1, 2, 'Bruno Lima Santos', 'bruno.lima@email.com', '51999910005', 0),
(6,  1, 2, 'Carla Lima Santos', 'carla.lima@email.com', '51999910006', 1),
(7,  1, 2, 'Daniel Lima', 'daniel.lima@email.com', '51999910007', 0),
(8,  1, 2, 'Elena Lima', 'elena.lima@email.com', '51999910008', 0),
(9,  1, 2, 'Fernando Lima', 'fernando.lima@email.com', '51999910009', 0),
(10, 1, 2, 'Gabriela Santos', 'gabriela.santos@email.com', '51999910010', 0),

-- Mesa 3: Padrinhos (5 pessoas alocadas)
(11, 1, 3, 'Heitor Pereira', 'heitor.pereira@email.com', '51999910011', 1),
(12, 1, 3, 'Isabela Rocha', 'isabela.rocha@email.com', '51999910012', 1),
(13, 1, 3, 'João Pedro Alves', 'joao.alves@email.com', '51999910013', 0),
(14, 1, 3, 'Larissa Melo', 'larissa.melo@email.com', '51999910014', 0),
(15, 1, 3, 'Marcelo Martins', 'marcelo.martins@email.com', '51999910015', 1),

-- Mesa 4: Amigos Faculdade (4 pessoas alocadas)
(16, 1, 4, 'Natalia Barbosa', 'natalia.barbosa@email.com', '51999910016', 0),
(17, 1, 4, 'Otávio Augusto', 'otavio.augusto@email.com', '51999910017', 2),
(18, 1, 4, 'Patricia Ribeiro', 'patricia.ribeiro@email.com', '51999910018', 0),
(19, 1, 4, 'Rafael Costa', 'rafael.costa@email.com', '51999910019', 1),

-- Mesa 5: Colegas de Trabalho (3 pessoas alocadas)
(20, 1, 5, 'Sabrina Ferraz', 'sabrina.ferraz@email.com', '51999910020', 0),
(21, 1, 5, 'Thiago Nunes', 'thiago.nunes@email.com', '51999910021', 1),
(22, 1, 5, 'Vanessa Camargo', 'vanessa.camargo@email.com', '51999910022', 0),

-- Sem Mesa Atribuída (mesa_id = NULL)
(23, 1, NULL, 'Alexandre Frota', 'alexandre.frota@email.com', '51999910023', 0),
(24, 1, NULL, 'Camila Pitanga', 'camila.pitanga@email.com', '51999910024', 1),
(25, 1, NULL, 'Diego Hypolito', 'diego.hypolito@email.com', '51999910025', 0),
(26, 1, NULL, 'Fernanda Montenegro', 'fernanda.m@email.com', '51999910026', 0),
(27, 1, NULL, 'Gisele Bündchen', 'gisele.b@email.com', '51999910027', 1),
(28, 1, NULL, 'Hernanes Lima', 'hernanes.l@email.com', '51999910028', 0),
(29, 1, NULL, 'Iza Cristina', 'iza.cristina@email.com', '51999910029', 0),
(30, 1, NULL, 'Juliana Paes', 'juliana.paes@email.com', '51999910030', 2),
(31, 1, NULL, 'Kléber Bambam', 'kleber.b@email.com', '51999910031', 0),
(32, 1, NULL, 'Luan Santana', 'luan.santana@email.com', '51999910032', 1),

-- Convidados Sem Convite Gerado (33, 34, 35) - Para testar LEFT JOIN + IS NULL
(33, 1, NULL, 'Marta Vieira', 'marta.v@email.com', '51999910033', 0),
(34, 1, NULL, 'Neymar da Silva', 'neymar.jr@email.com', '51999910034', 2),
(35, 1, NULL, 'Oscar Niemeyer', 'oscar.n@email.com', '51999910035', 0);


-- ------------------------------------------------------------
-- 5. CONVITES (32 convites para 35 convidados)
-- ------------------------------------------------------------
INSERT INTO convite (convidado_id, codigo, status, enviado_em, respondido_em) VALUES
-- Confirmados (18)
(1,  'WP8K2A1B', 'confirmado', '2026-10-01 09:00:00', '2026-10-02 14:20:00'),
(2,  'WP9M3C2D', 'confirmado', '2026-10-01 09:00:00', '2026-10-02 15:10:00'),
(3,  'WP1X4E3F', 'confirmado', '2026-10-01 09:00:00', '2026-10-03 11:00:00'),
(4,  'WP2Y5G4H', 'confirmado', '2026-10-01 09:00:00', '2026-10-03 18:45:00'),
(5,  'WP3Z6I5J', 'confirmado', '2026-10-01 09:00:00', '2026-10-04 08:30:00'),
(6,  'WP4A7K6L', 'confirmado', '2026-10-01 09:00:00', '2026-10-04 10:15:00'),
(7,  'WP5B8M7N', 'confirmado', '2026-10-01 09:00:00', '2026-10-05 16:00:00'),
(8,  'WP6C9O8P', 'confirmado', '2026-10-01 09:00:00', '2026-10-06 12:00:00'),
(9,  'WP7D0Q9R', 'confirmado', '2026-10-01 09:00:00', '2026-10-06 19:30:00'),
(10, 'WP8E1S0T', 'confirmado', '2026-10-01 09:00:00', '2026-10-07 09:00:00'),
(11, 'WP9F2U1V', 'confirmado', '2026-10-01 09:00:00', '2026-10-08 14:00:00'),
(12, 'WP0G3W2X', 'confirmado', '2026-10-01 09:00:00', '2026-10-08 20:10:00'),
(13, 'WP1H4Y3Z', 'confirmado', '2026-10-01 09:00:00', '2026-10-09 13:25:00'),
(16, 'WP4K7B6C', 'confirmado', '2026-10-01 09:00:00', '2026-10-10 11:40:00'),
(17, 'WP5L8D7E', 'confirmado', '2026-10-01 09:00:00', '2026-10-11 17:05:00'),
(20, 'WP8O1J0K', 'confirmado', '2026-10-01 09:00:00', '2026-10-12 10:00:00'),
(23, 'WP1R4P3Q', 'confirmado', '2026-10-01 09:00:00', '2026-10-13 15:50:00'),
(24, 'WP2S5R4S', 'confirmado', '2026-10-01 09:00:00', '2026-10-14 08:15:00'),

-- Pendentes (9)
(14, 'WP2I5A4B', 'pendente',   '2026-10-01 09:00:00', NULL),
(15, 'WP3J6C5D', 'pendente',   '2026-10-01 09:00:00', NULL),
(18, 'WP6M9F8G', 'pendente',   '2026-10-01 09:00:00', NULL),
(19, 'WP7N0H9I', 'pendente',   '2026-10-01 09:00:00', NULL),
(21, 'WP9P2L1M', 'pendente',   '2026-10-01 09:00:00', NULL),
(25, 'WP3T6T5U', 'pendente',   '2026-10-01 09:00:00', NULL),
(26, 'WP4U7V6W', 'pendente',   '2026-10-01 09:00:00', NULL),
(27, 'WP5V8X7Y', 'pendente',   '2026-10-01 09:00:00', NULL),
(28, 'WP6W9Z8A', 'pendente',   '2026-10-01 09:00:00', NULL),

-- Recusados (5)
(22, 'WP0Q3N2O', 'recusado',   '2026-10-01 09:00:00', '2026-10-05 10:12:00'),
(29, 'WP7X0B9C', 'recusado',   '2026-10-01 09:00:00', '2026-10-06 14:00:00'),
(30, 'WP8Y1D0E', 'recusado',   '2026-10-01 09:00:00', '2026-10-07 19:40:00'),
(31, 'WP9Z2F1G', 'recusado',   '2026-10-01 09:00:00', '2026-10-08 16:30:00'),
(32, 'WP0A3H2I', 'recusado',   '2026-10-01 09:00:00', '2026-10-09 21:00:00');


-- ------------------------------------------------------------
-- 6. CHECK-INS (8 registos de entrada na recepção)
-- Registados pelos utilizadores 3 e 4 (portaria)
-- ------------------------------------------------------------
INSERT INTO checkin (convidado_id, registrado_por, registrado_em) VALUES
(1,  3, '2026-11-21 18:45:12'),
(2,  3, '2026-11-21 18:46:05'),
(5,  4, '2026-11-21 19:02:30'),
(6,  4, '2026-11-21 19:03:15'),
(7,  4, '2026-11-21 19:10:00'),
(11, 3, '2026-11-21 19:15:42'),
(12, 3, '2026-11-21 19:18:20'),
(16, 4, '2026-11-21 19:25:00');

http://googleusercontent.com/immersive_entry_chip/0