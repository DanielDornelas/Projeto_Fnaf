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