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