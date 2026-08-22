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