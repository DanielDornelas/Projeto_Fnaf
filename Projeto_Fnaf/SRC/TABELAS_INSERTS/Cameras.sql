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