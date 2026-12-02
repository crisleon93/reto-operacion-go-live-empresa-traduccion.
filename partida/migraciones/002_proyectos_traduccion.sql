CREATE TABLE proyectos_traduccion (
    id SERIAL PRIMARY KEY,
    codigo_proyecto VARCHAR(20) NOT NULL UNIQUE,
    idioma_origen VARCHAR(40) NOT NULL,
    idioma_destino VARCHAR(40) NOT NULL,
    estado VARCHAR(30) NOT NULL,
    fecha_entrega DATE NOT NULL
);

INSERT INTO proyectos_traduccion
    (codigo_proyecto, idioma_origen, idioma_destino, estado, fecha_entrega)
VALUES
    ('TR-001', 'espanol', 'ingles', 'recibido', '2026-12-10'),
    ('TR-002', 'frances', 'espanol', 'en_traduccion', '2026-12-12'),
    ('TR-003', 'ingles', 'portugues', 'en_revision', '2026-12-14'),
    ('TR-004', 'italiano', 'espanol', 'recibido', '2026-12-16'),
    ('TR-005', 'aleman', 'ingles', 'entregado', '2026-12-18');