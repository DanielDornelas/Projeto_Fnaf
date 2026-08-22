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