/* ============================================================
   BANCO DE DADOS - FNAF
   ============================================================ */


/* ============================================================
   1. TABELA: ANIMATRONICOS
   ============================================================ */

CREATE TABLE ANIMATRONICOS (
    id_animatronico INT IDENTITY(1,1) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    nivel_agressividade INT NOT NULL,
    ativo BIT NOT NULL DEFAULT 1,

    CONSTRAINT CK_AGRESSIVIDADE
        CHECK (nivel_agressividade BETWEEN 1 AND 10)
);


-- Inserção dos animatrônicos
INSERT INTO ANIMATRONICOS
    (nome, tipo, nivel_agressividade, ativo)
VALUES
    ('Freddy Fazbear', 'Urso', 9, 1),
    ('Bonnie', 'Coelho', 8, 1),
    ('Chica', 'Galinha', 7, 1),
    ('Foxy', 'Raposa', 10, 1);


/* ============================================================
   2. TABELA: CAMERAS
   ============================================================ */

CREATE TABLE CAMERAS (
    id_camera INT IDENTITY(1,1) PRIMARY KEY,
    codigo VARCHAR(10) NOT NULL UNIQUE,
    localizacao VARCHAR(100) NOT NULL,
    tipo_area VARCHAR(50) NOT NULL
);


-- Inserção das câmeras
INSERT INTO CAMERAS
    (codigo, localizacao, tipo_area)
VALUES
    ('CAM 1A', 'Palco Principal', 'Palco'),
    ('CAM 1B', 'Área de Jantar', 'Sala'),
    ('CAM 1C', 'Pirate Cove', 'Área Especial'),
    ('CAM 2A', 'Corredor Oeste', 'Corredor'),
    ('CAM 2B', 'Corredor Oeste Próximo', 'Corredor'),
    ('CAM 3', 'Sala de Manutenção', 'Sala'),
    ('CAM 4A', 'Corredor Leste', 'Corredor'),
    ('CAM 4B', 'Corredor Leste Próximo', 'Corredor'),
    ('CAM 5', 'Banheiro', 'Banheiro'),
    ('CAM 6', 'Cozinha', 'Cozinha'),
    ('CAM 7', 'Banheiro Feminino', 'Banheiro');


/* ============================================================
   3. TABELA: NOITES
   ============================================================ */

CREATE TABLE NOITES (
    id_noite INT IDENTITY(1,1) PRIMARY KEY,
    numero_noite INT NOT NULL UNIQUE,
    dificuldade VARCHAR(30) NOT NULL,
    energia_inicial DECIMAL(5,2) NOT NULL DEFAULT 100,
    energia_final DECIMAL(5,2),
    concluida BIT NOT NULL DEFAULT 0,

    CONSTRAINT CK_NUMERO_NOITE
        CHECK (numero_noite BETWEEN 1 AND 7),

    CONSTRAINT CK_ENERGIA_INICIAL
        CHECK (energia_inicial BETWEEN 0 AND 100),

    CONSTRAINT CK_ENERGIA_FINAL
        CHECK (energia_final BETWEEN 0 AND 100)
);


-- Inserção das noites
INSERT INTO NOITES
    (numero_noite, dificuldade, energia_inicial, energia_final, concluida)
VALUES
    (1, 'Fácil', 100, 18, 1),
    (2, 'Fácil', 100, 14, 1),
    (3, 'Média', 100, 11, 1),
    (4, 'Média', 100, 7, 1),
    (5, 'Difícil', 100, 4, 1),
    (6, 'Muito Difícil', 100, 2, 1),
    (7, 'Personalizada', 100, 0, 0);


/* ============================================================
   4. TABELA: MOVIMENTACOES
   ============================================================ */

CREATE TABLE MOVIMENTACOES (
    id_movimentacao INT IDENTITY(1,1) PRIMARY KEY,
    id_noite INT NOT NULL,
    id_animatronico INT NOT NULL,
    id_camera INT NOT NULL,
    horario TIME NOT NULL,
    distancia_escritorio INT NOT NULL,

    CONSTRAINT FK_MOV_NOITE
        FOREIGN KEY (id_noite)
        REFERENCES NOITES(id_noite),

    CONSTRAINT FK_MOV_ANIMATRONICO
        FOREIGN KEY (id_animatronico)
        REFERENCES ANIMATRONICOS(id_animatronico),

    CONSTRAINT FK_MOV_CAMERA
        FOREIGN KEY (id_camera)
        REFERENCES CAMERAS(id_camera)
);


-- Inserção das movimentações
INSERT INTO MOVIMENTACOES
    (id_noite, id_animatronico, id_camera, horario, distancia_escritorio)
VALUES

    /* -------------------- NOITE 1 -------------------- */
    (1, 2, 1, '00:35', 5),
    (1, 3, 1, '00:48', 5),
    (1, 2, 2, '01:10', 4),
    (1, 3, 2, '01:25', 4),
    (1, 4, 3, '01:40', 6),
    (1, 2, 4, '02:05', 3),
    (1, 3, 7, '02:20', 3),
    (1, 2, 5, '02:50', 2),
    (1, 4, 3, '03:10', 5),
    (1, 3, 8, '03:35', 2),
    (1, 1, 1, '04:00', 6),
    (1, 2, 4, '04:25', 3),

    /* -------------------- NOITE 2 -------------------- */
    (2, 2, 1, '00:20', 5),
    (2, 3, 1, '00:30', 5),
    (2, 4, 3, '00:55', 6),
    (2, 2, 2, '01:05', 4),
    (2, 3, 2, '01:20', 4),
    (2, 1, 1, '01:45', 6),
    (2, 2, 4, '02:00', 3),
    (2, 3, 7, '02:15', 3),
    (2, 4, 3, '02:40', 5),
    (2, 1, 2, '03:00', 5),
    (2, 2, 5, '03:20', 2),
    (2, 3, 8, '03:45', 2),
    (2, 1, 4, '04:15', 3),
    (2, 4, 3, '04:40', 5),

    /* -------------------- NOITE 3 -------------------- */
    (3, 2, 1, '00:15', 5),
    (3, 3, 1, '00:25', 5),
    (3, 4, 3, '00:40', 6),
    (3, 1, 1, '01:00', 6),
    (3, 2, 2, '01:15', 4),
    (3, 3, 2, '01:30', 4),
    (3, 2, 4, '01:50', 3),
    (3, 4, 3, '02:10', 5),
    (3, 1, 2, '02:30', 5),
    (3, 3, 7, '02:45', 3),
    (3, 2, 5, '03:05', 2),
    (3, 4, 3, '03:30', 5),
    (3, 1, 4, '03:55', 3),
    (3, 2, 4, '04:20', 3),
    (3, 3, 8, '04:40', 2),
    (3, 1, 2, '05:00', 5),

    /* -------------------- NOITE 4 -------------------- */
    (4, 2, 1, '00:10', 5),
    (4, 3, 1, '00:20', 5),
    (4, 4, 3, '00:30', 6),
    (4, 1, 1, '00:50', 6),
    (4, 2, 2, '01:05', 4),
    (4, 3, 7, '01:20', 3),
    (4, 4, 3, '01:40', 5),
    (4, 2, 4, '01:55', 3),
    (4, 1, 2, '02:15', 5),
    (4, 3, 8, '02:30', 2),
    (4, 2, 5, '02:50', 2),
    (4, 4, 3, '03:10', 5),
    (4, 1, 4, '03:30', 3),
    (4, 2, 4, '03:50', 3),
    (4, 3, 7, '04:10', 3),
    (4, 1, 2, '04:30', 5),
    (4, 4, 3, '04:50', 5),
    (4, 2, 5, '05:10', 2),

    /* -------------------- NOITE 5 -------------------- */
    (5, 2, 1, '00:05', 5),
    (5, 3, 1, '00:15', 5),
    (5, 4, 3, '00:25', 6),
    (5, 1, 1, '00:35', 6),
    (5, 2, 2, '00:50', 4),
    (5, 3, 7, '01:05', 3),
    (5, 4, 3, '01:20', 5),
    (5, 2, 4, '01:35', 3),
    (5, 1, 2, '01:50', 5),
    (5, 3, 8, '02:05', 2),
    (5, 2, 5, '02:20', 2),
    (5, 4, 3, '02:35', 5),
    (5, 1, 4, '02:50', 3),
    (5, 2, 4, '03:05', 3),
    (5, 3, 7, '03:20', 3),
    (5, 4, 3, '03:35', 5),
    (5, 1, 2, '03:50', 5),
    (5, 2, 5, '04:05', 2),
    (5, 3, 8, '04:20', 2),
    (5, 4, 3, '04:35', 5),
    (5, 1, 4, '04:50', 3),
    (5, 2, 2, '05:10', 4);


/* ============================================================
   5. TABELA: EVENTOS
   ============================================================ */

CREATE TABLE EVENTOS (
    id_evento INT IDENTITY(1,1) PRIMARY KEY,
    id_noite INT NOT NULL,
    id_animatronico INT NULL,
    tipo_evento VARCHAR(50) NOT NULL,
    horario TIME NOT NULL,
    sucesso BIT NOT NULL,

    CONSTRAINT FK_EVENTO_NOITE
        FOREIGN KEY (id_noite)
        REFERENCES NOITES(id_noite),

    CONSTRAINT FK_EVENTO_ANIMATRONICO
        FOREIGN KEY (id_animatronico)
        REFERENCES ANIMATRONICOS(id_animatronico)
);


-- Inserção dos eventos
INSERT INTO EVENTOS
    (id_noite, id_animatronico, tipo_evento, horario, sucesso)
VALUES
    (1, 2, 'Aparição', '02:05', 1),
    (1, 3, 'Aparição', '02:20', 1),
    (1, 4, 'Atividade Pirate Cove', '03:10', 1),
    (1, NULL, 'Porta Esquerda Fechada', '04:30', 1),

    (2, 2, 'Aparição', '01:05', 1),
    (2, 3, 'Aparição', '01:20', 1),
    (2, 4, 'Atividade Pirate Cove', '02:40', 1),
    (2, 1, 'Aparição', '03:00', 1),
    (2, NULL, 'Uso Emergencial de Energia', '04:00', 1),

    (3, 2, 'Aparição', '01:15', 1),
    (3, 3, 'Aparição', '01:30', 1),
    (3, 4, 'Atividade Pirate Cove', '02:10', 1),
    (3, 1, 'Aparição', '02:30', 1),
    (3, 2, 'Ataque', '04:20', 0),

    (4, 2, 'Aparição', '01:05', 1),
    (4, 3, 'Aparição', '01:20', 1),
    (4, 4, 'Atividade Pirate Cove', '01:40', 1),
    (4, 1, 'Aparição', '02:15', 1),
    (4, 3, 'Ataque', '03:30', 0),
    (4, NULL, 'Porta Direita Fechada', '04:45', 1),

    (5, 2, 'Aparição', '00:50', 1),
    (5, 3, 'Aparição', '01:05', 1),
    (5, 4, 'Atividade Pirate Cove', '01:20', 1),
    (5, 1, 'Aparição', '01:50', 1),
    (5, 2, 'Ataque', '03:05', 0),
    (5, 4, 'Ataque', '04:35', 0),

    (6, 2, 'Aparição', '00:20', 1),
    (6, 3, 'Aparição', '00:35', 1),
    (6, 4, 'Atividade Pirate Cove', '00:50', 1),
    (6, 1, 'Aparição', '01:10', 1),
    (6, 1, 'Ataque', '02:40', 0),

    (7, 1, 'Aparição', '00:10', 1),
    (7, 2, 'Aparição', '00:15', 1),
    (7, 3, 'Aparição', '00:20', 1),
    (7, 4, 'Atividade Pirate Cove', '00:25', 1);


/* ============================================================
   6. TABELA: CONSUMO_ENERGIA
   ============================================================ */

CREATE TABLE CONSUMO_ENERGIA (
    id_consumo INT IDENTITY(1,1) PRIMARY KEY,
    id_noite INT NOT NULL,
    horario TIME NOT NULL,
    percentual_energia DECIMAL(5,2) NOT NULL,

    CONSTRAINT FK_ENERGIA_NOITE
        FOREIGN KEY (id_noite)
        REFERENCES NOITES(id_noite),

    CONSTRAINT CK_PERCENTUAL_ENERGIA
        CHECK (percentual_energia BETWEEN 0 AND 100)
);


-- Inserção do consumo de energia
INSERT INTO CONSUMO_ENERGIA
    (id_noite, horario, percentual_energia)
VALUES

    /* -------------------- NOITE 1 -------------------- */
    (1, '00:00', 100),
    (1, '01:00', 86),
    (1, '02:00', 70),
    (1, '03:00', 55),
    (1, '04:00', 38),
    (1, '05:00', 25),
    (1, '06:00', 18),

    /* -------------------- NOITE 2 -------------------- */
    (2, '00:00', 100),
    (2, '01:00', 83),
    (2, '02:00', 66),
    (2, '03:00', 50),
    (2, '04:00', 32),
    (2, '05:00', 20),
    (2, '06:00', 14),

    /* -------------------- NOITE 3 -------------------- */
    (3, '00:00', 100),
    (3, '01:00', 80),
    (3, '02:00', 61),
    (3, '03:00', 45),
    (3, '04:00', 29),
    (3, '05:00', 16),
    (3, '06:00', 11),

    /* -------------------- NOITE 4 -------------------- */
    (4, '00:00', 100),
    (4, '01:00', 78),
    (4, '02:00', 57),
    (4, '03:00', 39),
    (4, '04:00', 21),
    (4, '05:00', 12),
    (4, '06:00', 7),

    /* -------------------- NOITE 5 -------------------- */
    (5, '00:00', 100),
    (5, '01:00', 75),
    (5, '02:00', 51),
    (5, '03:00', 32),
    (5, '04:00', 18),
    (5, '05:00', 9),
    (5, '06:00', 4),

    /* -------------------- NOITE 6 -------------------- */
    (6, '00:00', 100),
    (6, '01:00', 69),
    (6, '02:00', 44),
    (6, '03:00', 26),
    (6, '04:00', 13),
    (6, '05:00', 5),
    (6, '06:00', 2),

    /* -------------------- NOITE 7 -------------------- */
    (7, '00:00', 100),
    (7, '01:00', 62),
    (7, '02:00', 38),
    (7, '03:00', 20),
    (7, '04:00', 9),
    (7, '05:00', 3),
    (7, '06:00', 0);


/* ============================================================
   7. TABELA: PARTIDAS
   ============================================================ */

CREATE TABLE PARTIDAS (
    id_partida INT IDENTITY(1,1) PRIMARY KEY,
    id_noite INT NOT NULL,
    tentativa INT NOT NULL,
    resultado VARCHAR(20) NOT NULL,
    horario_inicio TIME NOT NULL,
    horario_fim TIME NOT NULL,
    pontuacao INT NOT NULL,

    CONSTRAINT FK_PARTIDA_NOITE
        FOREIGN KEY (id_noite)
        REFERENCES NOITES(id_noite),

    CONSTRAINT CK_RESULTADO
        CHECK (resultado IN ('VITORIA', 'DERROTA')),

    CONSTRAINT CK_PONTUACAO
        CHECK (pontuacao >= 0)
);


-- Inserção das partidas
INSERT INTO PARTIDAS
    (id_noite, tentativa, resultado, horario_inicio, horario_fim, pontuacao)
VALUES
    (1, 1, 'VITORIA', '00:00', '06:00', 1200),
    (1, 2, 'VITORIA', '00:00', '06:00', 1350),

    (2, 1, 'DERROTA', '00:00', '04:40', 850),
    (2, 2, 'VITORIA', '00:00', '06:00', 1500),

    (3, 1, 'DERROTA', '00:00', '05:10', 1100),
    (3, 2, 'VITORIA', '00:00', '06:00', 1650),

    (4, 1, 'DERROTA', '00:00', '03:30', 700),
    (4, 2, 'DERROTA', '00:00', '04:20', 900),
    (4, 3, 'VITORIA', '00:00', '06:00', 1800),

    (5, 1, 'DERROTA', '00:00', '03:05', 650),
    (5, 2, 'DERROTA', '00:00', '04:35', 800),
    (5, 3, 'VITORIA', '00:00', '06:00', 1950),

    (6, 1, 'DERROTA', '00:00', '02:40', 500),
    (6, 2, 'DERROTA', '00:00', '03:20', 600),
    (6, 3, 'VITORIA', '00:00', '06:00', 2100),

    (7, 1, 'DERROTA', '00:00', '02:00', 400),
    (7, 2, 'DERROTA', '00:00', '01:40', 300);


/* ============================================================
   8. CONSULTAS DE CONFERÊNCIA
   ============================================================ */

SELECT * FROM ANIMATRONICOS;

SELECT * FROM CAMERAS;

SELECT * FROM NOITES;

SELECT * FROM MOVIMENTACOES;

SELECT * FROM EVENTOS;

SELECT * FROM CONSUMO_ENERGIA;

SELECT * FROM PARTIDAS;


/* ============================================================
   9. RANKING GERAL DE MOVIMENTAÇÕES POR ANIMATRÔNICO
   ============================================================ */

WITH ATIVO AS (
    SELECT
        A.nome,
        M.id_animatronico,
        COUNT(*) AS qtd_movimentacoes,

        ROW_NUMBER() OVER (
            ORDER BY COUNT(*) DESC
        ) AS ranking

    FROM ANIMATRONICOS A

    INNER JOIN MOVIMENTACOES M
        ON A.id_animatronico = M.id_animatronico

    GROUP BY
        A.nome,
        M.id_animatronico
)

SELECT *
FROM ATIVO
ORDER BY ranking;


/* ============================================================
   10. RANKING DE MOVIMENTAÇÕES POR NOITE
   ============================================================ */

WITH NOITESS AS (
    SELECT
        N.numero_noite,
        A.nome,
        M.id_animatronico,
        COUNT(*) AS qtd,

        ROW_NUMBER() OVER (
            PARTITION BY N.numero_noite
            ORDER BY COUNT(*) DESC
        ) AS ranking

    FROM MOVIMENTACOES M

    INNER JOIN ANIMATRONICOS A
        ON A.id_animatronico = M.id_animatronico

    INNER JOIN NOITES N
        ON N.id_noite = M.id_noite

    GROUP BY
        N.numero_noite,
        A.nome,
        M.id_animatronico
)

SELECT *
FROM NOITESS
ORDER BY
    numero_noite,
    ranking;