USE pixel_security_360;

# Modulo de Usuario
CREATE TABLE usuarios (
	id_usuario INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    nombre_usuario VARCHAR(50) NOT NULL UNIQUE,
    contrasena VARCHAR(255) NOT NULL,
    token VARCHAR(255),
    ciudad VARCHAR(100),
    sexo CHAR(1),
    estado_civil VARCHAR(50),
    tipo_empresa ENUM('publica', 'privada') NOT NULL,
    direccion TEXT,
    tipo_usuario ENUM('Cliente', 'Administrador', 'Vendedor', 'Ejecutivo', 'Otros') NOT NULL
);

INSERT INTO usuarios (nombre, apellido, nombre_usuario, contraseña, token, ciudad, sexo, estado_civil, tipo_empresa, direccion, tipo_usuario) VALUES
('Juan', 'Pérez', 'jperez_sec', '$2y$10$Hash1', 'tok_001', 'Panamá', 'M', 'Soltero', 'privada', 'Calle 50, Edificio Security', 'Cliente'),
('María', 'Gómez', 'mgomez_admin', '$2y$10$Hash2', 'tok_002', 'Chitré', 'F', 'Casado', 'pública', 'Av. Central, Local 4', 'Administrador'),
('Carlos', 'Mendoza', 'cmendoza_vendedor', '$2y$10$Hash3', 'tok_003', 'David', 'M', 'Soltero', 'privada', 'Barrio Bolívar', 'Vendedor'),
('Ana', 'Rodríguez', 'arodriguez_exec', '$2y$10$Hash4', 'tok_004', 'Santiago', 'F', 'Divorciado', 'privada', 'Calle Sexta', 'Ejecutivo'),
('Luis', 'Castillo', 'lcastillo_client', '$2y$10$Hash5', 'tok_005', 'Panamá', 'M', 'Casado', 'pública', 'Costa del Este', 'Cliente'),
('Elena', 'Vega', 'evega_sec', '$2y$10$Hash6', 'tok_006', 'La Chorrera', 'F', 'Soltero', 'privada', 'Av. Las Américas', 'Otros'),
('Ricardo', 'Sánchez', 'rsanchez_client', '$2y$10$Hash7', 'tok_007', 'Colón', 'M', 'Casado', 'privada', 'Calle 13 Avenida Meléndez', 'Cliente'),
('Sofia', 'López', 'slopez_admin', '$2y$10$Hash8', 'tok_008', 'Panamá', 'F', 'Soltero', 'privada', 'El Cangrejo', 'Administrador'),
('Roberto', 'Díaz', 'rdiaz_exec', '$2y$10$Hash9', 'tok_009', 'Penonomé', 'M', 'Viudo', 'pública', 'Via Principal', 'Ejecutivo'),
('Lucía', 'Martínez', 'lmartinez_client', '$2y$10$Hash10', 'tok_010', 'Las Tablas', 'F', 'Casado', 'privada', 'Barrio Praga', 'Cliente');

# Modulo de Autenticación
CREATE TABLE autenticacion (
	id_autenticacion INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    nombre_usuario VARCHAR(50) NOT NULL,
    contraseña VARCHAR(255) NOT NULL,
    agente_usuario VARCHAR(255) NOT NULL,
    token VARCHAR(255) NOT NULL,
    fecha_acceso TIMESTAMP DEFAULT CURRENT_TIMESTAMP, 
    
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

INSERT INTO autenticacion (id_usuario, nombre_usuario, contraseña, agente_usuario, token) VALUES
(1, 'jperez_sec', '$2y$10$Hash1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/126.0.0', 'sess_001'),
(2, 'mgomez_admin', '$2y$10$Hash2', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Safari', 'sess_002'),
(3, 'cmendoza_vendedor', '$2y$10$Hash3', 'Mozilla/5.0 (Android 13; Mobile) AppleWebKit/537.36', 'sess_003'),
(4, 'arodriguez_exec', '$2y$10$Hash4', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X)', 'sess_004'),
(5, 'lcastillo_client', '$2y$10$Hash5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:109.0) Firefox', 'sess_005'),
(1, 'jperez_sec', '$2y$10$Hash1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5 like Mac OS X)', 'sess_006'),
(7, 'rsanchez_client', '$2y$10$Hash7', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Edge/114.0.0', 'sess_007'),
(8, 'slopez_admin', '$2y$10$Hash8', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) Chrome/126', 'sess_008'),
(10, 'lmartinez_client', '$2y$10$Hash10', 'Mozilla/5.0 (Linux; Android 10) Edge Mobile', 'sess_009'),
(5, 'lcastillo_client', '$2y$10$Hash5', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/126.0.0', 'sess_010');

# Modulo de Tipos de pruebas
CREATE TABLE tipos_pruebas (
	id_prueba INT AUTO_INCREMENT PRIMARY KEY,
    referencia VARCHAR(50) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    fecha_ingreso DATE NOT NULL,
    estado ENUM('activo', 'desactivado') NOT NULL DEFAULT 'activo'
);

INSERT INTO tipos_pruebas (referencia, nombre, descripcion, fecha_ingreso, estado) VALUES
('REF-001', 'Reconocimiento Pasivo', 'Recolección de información sin interactuar directamente con el objetivo.', '2026-06-19', 'activo'),
('REF-002', 'Reconocimiento Activo', 'Escaneo y herramientas que interactúan con los sistemas del objetivo.', '2025-05-15', 'activo'),
('REF-003', 'Análisis de Vulnerabilidades Automatizado', 'Uso de scanners automáticos para detectar fallas conocidas.', '2026-04-05', 'activo'),
('REF-004', 'Análisis de Vulnerabilidades Manual', 'Verificación minuciosa y lógica hecha por un analista.', '2026-06-14', 'activo'),
('REF-005', 'Explotación de Redes', 'Ataques dirigidos a la infraestructura de red y protocolos.', '2026-07-10', 'activo'),
('REF-006', 'Explotación Web', 'Ataques orientados a aplicaciones web (SQLi, XSS, etc.).', '2024-11-20', 'activo'),
('REF-007', 'Escalar Privilegios Local', 'Incrementar accesos comprometidos dentro de un sistema operativo.', '2026-01-23', 'activo'),
('REF-008', 'Post-Explotación y Pivoteo', 'Movimiento lateral para alcanzar otros sistemas internos de la red.', '2026-07-19', 'activo'),
('REF-009', 'Prueba de Ingeniería Social', 'Evaluación del factor humano mediante simulaciones de Phishing.', '2026-06-29', 'desactivado'),
('REF-010', 'Prueba de Seguridad Inalámbrica', 'Auditoría a la seguridad y contraseñas de las redes Wi-Fi.', '2026-06-19', 'activo');

# Modulo de Pagos
CREATE TABLE pagos (
	id_pago INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    numero_tarjeta_enmascarada VARCHAR(20) NOT NULL,
    nombre_titular VARCHAR(150) NOT NULL,
    cvc_enmascarada VARCHAR(4) NOT NULL,
    mes_expiracion CHAR(2) NOT NULL,
    año_expiracion CHAR(4) NOT NULL,
    monto_pago DECIMAL(10, 2) DEFAULT 0.00,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estado_pago VARCHAR(50) DEFAULT 'Pendiente',
    
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

INSERT INTO pagos (id_usuario, numero_tarjeta_enmascarada, nombre_titular, cvc_enmascarada, mes_expiracion, año_expiracion, monto_pago, estado_pago) VALUES
(1, '**** **** **** 5543', 'Juan Pérez', '***', '12', '2030', 150.00, 'Completado'),
(5, '**** **** **** 1122', 'Luis Castillo', '***', '05', '2029', 350.00, 'Completado'),
(7, '**** **** **** 9988', 'Ricardo Sánchez', '***', '08', '2028', 500.00, 'Completado'),
(10, '**** **** **** 4433', 'Lucía Martínez', '***', '02', '2031', 200.00, 'Completado'),
(1, '**** **** **** 8877', 'Juan Pérez', '***', '11', '2027', 0.00, 'Rechazado'),
(5, '**** **** **** 6543', 'Luis Castillo O.', '***', '09', '2032', 120.00, 'Completado'),
(7, '**** **** **** 4455', 'Corporate Solutions', '***', '01', '2030', 1500.00, 'Completado'),
(10, '**** **** **** 7766', 'Lucía Martínez', '***', '06', '2029', 80.00, 'Pendiente'),
(1, '**** **** **** 1111', 'Juan Pérez', '***', '04', '2028', 300.00, 'Completado'),
(5, '**** **** **** 2222', 'Luis Castillo', '***', '07', '2031', 450.00, 'Completado');

# Modulo de reporte
CREATE TABLE reporte (
	id_reporte INT AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_prueba INT NOT NULL,
    titulo_reporte VARCHAR(150) NOT NULL,
    descripcion_hallazgo TEXT NOT NULL,
    nivel_riesgo ENUM('Bajo', 'Medio', 'Alto', 'Critico') NOT NULL,
    fecha_generacion TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    FOREIGN KEY (id_prueba) REFERENCES tipos_pruebas(id_prueba) 
);

INSERT INTO reporte (id_usuario, id_prueba, titulo_reporte, descripcion_hallazgo, nivel_riesgo, recomendacion, archivo_pdf_url) VALUES
(1, 2, 'Escaneo Inicial de Puertos', 'Se detectaron puertos SMB expuestos a internet.', 'Alto', 'Cerrar el puerto 445 o restringirlo mediante Firewall corporativo.', 'https://storage.local/rep-01.pdf'),
(5, 6, 'Inyección SQL en Formulario de Login', 'Falta de sanitización en el parámetro "username" permite saltar la autenticación.', 'Crítico', 'Implementar consultas preparadas (Prepared Statements).', 'https://storage.local/rep-02.pdf'),
(7, 3, 'Software Desactualizado en Servidor', 'Servidor IIS ejecutando versión con vulnerabilidad pública conocida.', 'Medio', 'Actualizar el servidor web a la última versión acumulativa.', 'https://storage.local/rep-03.pdf'),
(10, 1, 'Exposición de Datos en Repositorios', 'Repositorio Git público contiene llaves API de producción expuestas.', 'Crítico', 'Revocar las llaves API comprometidas de forma inmediata y usar .gitignore.', 'https://storage.local/rep-04.pdf'),
(1, 5, 'Uso de Cifrados Débiles en SSH', 'El servidor SSH acepta algoritmos de cifrado obsoletos tipo CBC.', 'Bajo', 'Deshabilitar los cifrados débiles en la configuración de sshd_config.', 'https://storage.local/rep-05.pdf'),
(5, 4, 'Ausencia de Atributos de Seguridad en Cookies', 'Las cookies de sesión no cuentan con los flags Secure y HttpOnly.', 'Medio', 'Configurar el servidor de aplicaciones para forzar el uso de HttpOnly.', 'https://storage.local/rep-06.pdf'),
(7, 10, 'Red Wi-Fi de Invitados Mal Aislada', 'Desde la red Wi-Fi de invitados es posible alcanzar servidores de la LAN principal.', 'Alto', 'Implementar VLANs estrictas y reglas de aislamiento de red.', 'https://storage.local/rep-07.pdf'),
(10, 7, 'Permisos Incorrectos en Archivo de Configuración', 'Cualquier usuario del sistema operativo puede leer credenciales de la BD.', 'Alto', 'Restringir los privilegios del archivo únicamente al usuario administrador.', 'https://storage.local/rep-08.pdf'),
(1, 8, 'Movimiento Lateral Exitoso vía WinRM', 'Credenciales reutilizadas en múltiples servidores facilitaron el pivoteo.', 'Alto', 'Implementar políticas de contraseñas únicas para administradores locales (LAPS).', 'https://storage.local/rep-09.pdf'),
(5, 9, 'Falta de Cabeceras de Seguridad Web', 'No se detecta la cabecera Content-Security-Policy (CSP).', 'Informativo', 'Agregar la cabecera CSP para mitigar riesgos de ataques XSS.', 'https://storage.local/rep-10.pdf');