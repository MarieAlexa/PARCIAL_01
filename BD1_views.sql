CREATE VIEW vista_negocio_simple AS
SELECT 
    u.id_usuario,
    u.nombre,
    u.apellido,
    c.id_plan,
    c.precio_acordado,
    c.estado AS estado_contrato
FROM Usuario u
INNER JOIN Contrato c ON u.id_usuario = c.id_usuario;

SELECT * FROM vista_negocio_simple;

CREATE VIEW vista_seguridad_simple AS
SELECT 
    id_usuario,
    nombre,
    apellido,
    rol,
    estado
FROM Usuario;

SELECT * FROM vista_seguridad_simple;

CREATE VIEW vista_auditoria_simple AS
SELECT 
    id_log,
    id_usuario,
    fecha_hora,
    ip_origen,
    resultados AS resultado_acceso
FROM acesso_log;

SELECT * FROM vista_auditoria_simple;