SHOW DATABASES;

USE db2_parcial; 

#1
CREATE TABLE Servicio (
    id_servicio INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_servicio VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    precio_base DECIMAL(10, 2) NOT NULL CHECK (precio_base >= 0),
    tipo_servicio ENUM('SaaS', 'PaaS', 'IaaS', 'Soporte') NOT NULL, 
    estado ENUM('Activo', 'Inactivo', 'Mantenimiento') NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE                             
);

INSERT INTO Servicio (nombre_servicio, descripcion, precio_base, tipo_servicio, estado, activo) VALUES
('Conectividad de Fibra Empresa', 'Enlace simétrico de alta velocidad', 150.00, 'SaaS', 'Activo', TRUE),
('Hosting Base de Datos MariaDB', 'Instancias administradas en la nube', 45.00, 'PaaS', 'Activo', TRUE),
('Servidor Virtual VPS Linux', 'Infraestructura como servicio escalable', 25.00, 'IaaS', 'Activo', TRUE),
('Soporte Técnico Redes', 'Mantenimiento preventivo y correctivo', 75.00, 'Soporte', 'Activo', TRUE),
('Faith-Cloud Core', 'Sistema de gestión institucional centralizado', 80.00, 'SaaS', 'Activo', TRUE),
('Backup Automatizado', 'Copia de seguridad en la nube diaria', 15.00, 'SaaS', 'Activo', TRUE),
('Seguridad Perimetral Firewall', 'Monitoreo de tráfico y mitigación de riesgos', 110.00, 'IaaS', 'Activo', TRUE),
('Telefonía IP Comercial', 'Central telefónica virtual con conmutador', 35.00, 'SaaS', 'Mantenimiento', FALSE),
('Consultoría de Sistemas', 'Auditoría y diseño de topologías', 200.00, 'Soporte', 'Activo', TRUE),
('Licenciamiento SQL Premium', 'Acceso a funciones avanzadas de reportería', 90.00, 'SaaS', 'Inactivo', FALSE);

#2
CREATE TABLE Plan_Servicio (
    id_plan INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_servicio INT NOT NULL,
    nombre_plan VARCHAR(100) NOT NULL UNIQUE,
    precio_mensual DECIMAL(10, 2) NOT NULL CHECK (precio_mensual >= 0),
    duracion_mes INT NOT NULL CHECK (duracion_mes > 0),
    limite_usuario INT NOT NULL,
    caracteristicas TEXT,
    tipo_plan ENUM('Basico', 'Estandar', 'Premium', 'Corporativo') NOT NULL, 
    activo BOOLEAN NOT NULL DEFAULT TRUE,                                    
    
   
    FOREIGN KEY (id_servicio) REFERENCES Servicio(id_servicio) 
);

INSERT INTO Plan_Servicio (id_servicio, nombre_plan, precio_mensual, duracion_mes, limite_usuario, caracteristicas, tipo_plan, activo) VALUES
(1, 'Fibra Pyme 100M', 150.00, 12, 15, '100 Mbps simétricos con IP fija', 'Basico', TRUE),
(1, 'Fibra Corporate 500M', 450.00, 24, 100, '500 Mbps simétricos, SLA 99.9%', 'Corporativo', TRUE),
(2, 'MariaDB Cloud Starter', 45.00, 1, 5, '5GB almacenamiento, 2GB RAM', 'Basico', TRUE),
(2, 'MariaDB Cloud Pro', 120.00, 12, 30, '50GB almacenamiento, 8GB RAM', 'Estandar', TRUE),
(3, 'VPS Desarrollo v1', 25.00, 1, 2, '1 vCPU, 2GB RAM, Ubuntu 22.04', 'Basico', TRUE),
(3, 'VPS Production High', 115.00, 6, 20, '4 vCPU, 16GB RAM, Docker preinstalado', 'Premium', TRUE),
(5, 'Faith-Cloud Básico', 80.00, 12, 50, 'Módulo de membresías y reportes simples', 'Basico', TRUE),
(5, 'Faith-Cloud Total', 190.00, 12, 500, 'Todos los módulos e integraciones de pago', 'Premium', TRUE),
(7, 'Firewall Gestionado Express', 110.00, 12, 10, 'Soporte 8x5 y reglas básicas', 'Estandar', TRUE),
(9, 'Auditoría Anual Sistemas', 1200.00, 1, 1, 'Evaluación completa de infraestructura', 'Corporativo', TRUE);

#3
CREATE TABLE Usuario (
    id_usuario INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefono VARCHAR(20),
    fecha_registro DATE NOT NULL DEFAULT (CURRENT_DATE),
    ultima_fecha_actualizacion DATE,
    rol ENUM('Administrador', 'Cliente', 'Soporte', 'Auditor') NOT NULL, 
    estado ENUM('Activo', 'Inactivo', 'Suspendido') NOT NULL,
    recibe_notificaciones BOOLEAN NOT NULL DEFAULT TRUE                  
);

INSERT INTO Usuario (nombre, apellido, email, telefono, fecha_registro, ultima_fecha_actualizacion, rol, estado, recibe_notificaciones) VALUES
('Cris', 'Alejo', 'cris.alejo@sistema.com', '+50760011111', '2026-01-10', '2026-06-01', 'Administrador', 'Activo', TRUE),
('Alexa', 'Ramirez', 'alexa.ramirez@sistema.com', '+50760022222', '2026-01-12', '2026-05-15', 'Administrador', 'Activo', TRUE),
('Juan', 'Pérez', 'juan.perez@cliente.com', '+50760033333', '2026-02-20', NULL, 'Cliente', 'Activo', TRUE),
('Maria', 'Gómez', 'maria.gomez@cliente.com', '+50760044444', '2026-03-01', '2026-03-02', 'Cliente', 'Activo', FALSE),
('Carlos', 'Rodríguez', 'carlos.rod@soporte.com', '+50760055555', '2026-03-15', NULL, 'Soporte', 'Activo', TRUE),
('Luis', 'Martínez', 'luis.martinez@auditor.com', '+50760066666', '2026-04-01', NULL, 'Auditor', 'Activo', TRUE),
('Ana', 'Sánchez', 'ana.sanchez@cliente.com', '+50760077777', '2026-04-10', NULL, 'Cliente', 'Suspendido', FALSE),
('Jorge', 'Villarreal', 'jorge.v@cliente.com', '+50760088888', '2026-04-22', NULL, 'Cliente', 'Activo', TRUE),
('Elena', 'Díaz', 'elena.diaz@cliente.com', '+50760099999', '2026-05-05', NULL, 'Cliente', 'Inactivo', FALSE),
('Roberto', 'Castillo', 'roberto.c@cliente.com', '+50760100000', '2026-05-20', NULL, 'Cliente', 'Activo', TRUE);

#4
CREATE TABLE Credenciales (
    id_credencial INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL UNIQUE, 
    password VARCHAR(255) NOT NULL,
    fecha_ult_cambio DATE NOT NULL DEFAULT (CURRENT_DATE),
    intentos_fallidos INT NOT NULL DEFAULT 0 CHECK (intentos_fallidos >= 0),
    nivel_seguridad ENUM('Bajo', 'Medio', 'Alto') NOT NULL, 
    activo BOOLEAN NOT NULL DEFAULT TRUE,                   
    fecha_expiracion DATE NOT NULL,
    
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario) 
);

INSERT INTO Credenciales (id_usuario, password, fecha_ult_cambio, intentos_fallidos, nivel_seguridad, activo, fecha_expiracion) VALUES
(1, '$2b$12$K7wH1vO2m...', '2026-01-10', 0, 'Alto', TRUE, '2026-12-31'),
(2, '$2b$12$L8xI2wP3n...', '2026-01-12', 0, 'Alto', TRUE, '2026-12-31'),
(3, '$2b$12$M9yJ3xq4o...', '2026-02-20', 1, 'Medio', TRUE, '2026-08-20'),
(4, '$2b$12$N0zK4yr5p...', '2026-03-01', 0, 'Medio', TRUE, '2026-09-01'),
(5, '$2b$12$O1aL5zs6q...', '2026-03-15', 0, 'Alto', TRUE, '2026-09-15'),
(6, '$2b$12$P2bM6at7r...', '2026-04-01', 3, 'Alto', TRUE, '2026-10-01'),
(7, '$2b$12$Q3cN7bu8s...', '2026-04-10', 5, 'Bajo', FALSE, '2026-07-10'),
(8, '$2b$12$R4dO8cv9t...', '2026-04-22', 0, 'Medio', TRUE, '2026-10-22'),
(9, '$2b$12$S5eP9dw0u...', '2026-05-05', 0, 'Bajo', TRUE, '2026-11-05'),
(10, '$2b$12$T6fQ0ex1v...', '2026-05-20', 1, 'Medio', TRUE, '2026-11-20');

#5
CREATE TABLE Contrato (
    id_contrato INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_plan INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE CHECK (fecha_fin >= fecha_inicio),
    precio_acordado DECIMAL(10, 2) NOT NULL CHECK (precio_acordado >= 0),
    observaciones TEXT,
    fecha_creacion DATE NOT NULL DEFAULT (CURRENT_DATE),
    tipo_renovacion ENUM('Automatica', 'Manual', 'Sin Renovacion') NOT NULL, 
    estado ENUM('Vigente', 'Vencido', 'Cancelado') NOT NULL,
    renovado BOOLEAN NOT NULL DEFAULT FALSE,                                 

    UNIQUE (id_usuario, id_plan, fecha_inicio),
    
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_plan) REFERENCES Plan_Servicio(id_plan)
);

INSERT INTO Contrato (id_usuario, id_plan, fecha_inicio, fecha_fin, precio_acordado, observaciones, fecha_creacion, tipo_renovacion, estado, renovado) VALUES
(3, 1, '2026-02-20', '2027-02-20', 150.00, 'Descuento por instalación exonerada', '2026-02-20', 'Automatica', 'Vigente', FALSE),
(4, 3, '2026-03-01', '2026-04-01', 25.00, 'Contrato mensual estándar', '2026-03-01', 'Manual', 'Vencido', TRUE),
(4, 4, '2026-04-01', '2027-04-01', 120.00, 'Migración de plan básico a pro', '2026-04-01', 'Automatica', 'Vigente', FALSE),
(7, 5, '2026-04-10', '2027-04-10', 80.00, 'Cuenta congelada temporalmente', '2026-04-10', 'Sin Renovacion', 'Cancelado', FALSE),
(8, 7, '2026-04-22', '2027-04-22', 110.00, 'Configuración inicial incluida', '2026-04-22', 'Automatica', 'Vigente', FALSE),
(10, 8, '2026-05-20', '2027-05-20', 190.00, 'Cliente corporativo del sector ONG', '2026-05-20', 'Automatica', 'Vigente', FALSE),
(3, 3, '2026-03-01', '2026-04-01', 25.00, 'Servidor de pruebas temporal', '2026-03-01', 'Sin Renovacion', 'Vencido', FALSE),
(9, 5, '2026-05-05', '2027-05-05', 80.00, 'Baja del servicio solicitada por correo', '2026-05-05', 'Manual', 'Cancelado', FALSE),
(8, 2, '2026-05-01', '2026-06-01', 45.00, 'Base de datos temporal de desarrollo', '2026-05-01', 'Manual', 'Vencido', FALSE),
(10, 9, '2026-06-01', '2027-06-01', 110.00, 'Adición de seguridad perimetral', '2026-06-01', 'Automatica', 'Vigente', FALSE);

#6
CREATE TABLE Factura (
    id_factura INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_contrato INT NOT NULL,
    num_factura VARCHAR(50) NOT NULL UNIQUE,
    monto_total DECIMAL(10, 2) NOT NULL CHECK (monto_total >= 0),
    impuestos DECIMAL(10, 2) NOT NULL CHECK (impuestos >= 0),
    fecha_emision DATE NOT NULL DEFAULT (CURRENT_DATE),
    fecha_vencimiento DATE NOT NULL,
    metodo_envio ENUM('Email', 'Fisico', 'SMS') NOT NULL, 
    estado ENUM('Pagada', 'Pendiente', 'Anulada') NOT NULL,
    notificada BOOLEAN NOT NULL DEFAULT FALSE,            
    
    
    FOREIGN KEY (id_contrato) REFERENCES Contrato(id_contrato)
);

INSERT INTO Factura (id_contrato, num_factura, monto_total, impuestos, fecha_emision, fecha_vencimiento, metodo_envio, estado, notificada) VALUES
(1, 'FAC-2026-001', 160.50, 10.50, '2026-02-20', '2026-03-05', 'Email', 'Pagada', TRUE),
(2, 'FAC-2026-002', 26.75, 1.75, '2026-03-01', '2026-03-15', 'Email', 'Pagada', TRUE),
(3, 'FAC-2026-003', 128.40, 8.40, '2026-04-01', '2026-04-15', 'Email', 'Pagada', TRUE),
(4, 'FAC-2026-004', 85.60, 5.60, '2026-04-10', '2026-04-25', 'SMS', 'Anulada', TRUE),
(5, 'FAC-2026-005', 117.70, 7.70, '2026-04-22', '2026-05-07', 'Email', 'Pagada', TRUE),
(6, 'FAC-2026-006', 203.30, 13.30, '2026-05-20', '2026-06-04', 'Fisico', 'Pendiente', TRUE),
(7, 'FAC-2026-007', 26.75, 1.75, '2026-03-01', '2026-03-15', 'Email', 'Pagada', TRUE),
(1, 'FAC-2026-008', 160.50, 10.50, '2026-03-20', '2026-04-04', 'Email', 'Pagada', TRUE),
(1, 'FAC-2026-009', 160.50, 10.50, '2026-04-20', '2026-05-04', 'Email', 'Pendiente', TRUE),
(10, 'FAC-2026-010', 117.70, 7.70, '2026-06-01', '2026-06-15', 'Email', 'Pendiente', FALSE);

#7
CREATE TABLE Pagos (
    id_pago INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_factura INT NOT NULL,
    monto_pago DECIMAL(10, 2) NOT NULL CHECK (monto_pago > 0),
    fecha_pago DATE NOT NULL DEFAULT (CURRENT_DATE),
    transacciones VARCHAR(100) NOT NULL UNIQUE, 
    metodo_pago ENUM('Efectivo', 'Tarjeta', 'Transferencia', 'ACH') NOT NULL, 
    estado_cuenta ENUM('Conciliado', 'Pendiente', 'Rechazado') NOT NULL,
    comprobante_emitido BOOLEAN NOT NULL DEFAULT TRUE,                       
    
    
    FOREIGN KEY (id_factura) REFERENCES Factura(id_factura)
);

INSERT INTO Pagos (id_factura, monto_pago, fecha_pago, transacciones, metodo_pago, estado_cuenta, comprobante_emitido) VALUES
(1, 160.50, '2026-02-22', 'TXN-990011', 'Transferencia', 'Conciliado', TRUE),
(2, 26.75, '2026-03-02', 'TXN-990012', 'Tarjeta', 'Conciliado', TRUE),
(3, 128.40, '2026-04-02', 'TXN-990013', 'ACH', 'Conciliado', TRUE),
(5, 117.70, '2026-04-25', 'TXN-990014', 'Tarjeta', 'Conciliado', TRUE),
(7, 26.75, '2026-03-05', 'TXN-990015', 'Efectivo', 'Conciliado', TRUE),
(8, 160.50, '2026-03-22', 'TXN-990016', 'Transferencia', 'Conciliado', TRUE),
(9, 160.50, '2026-05-10', 'TXN-990017', 'Tarjeta', 'Rechazado', FALSE), 
(6, 203.30, '2026-06-10', 'TXN-990018', 'ACH', 'Pendiente', FALSE),
(1, 160.50, '2026-02-22', 'TXN-990019', 'Transferencia', 'Conciliado', TRUE),
(3, 128.40, '2026-04-03', 'TXN-990020', 'Tarjeta', 'Conciliado', TRUE);

#8
CREATE TABLE Metodo_Pago (
    id_metodo INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    tipo_metodo ENUM('Credito', 'Debito', 'PayPal', 'Crypto') NOT NULL, 
    num_enmascarado VARCHAR(20) NOT NULL,
    nombre_titular VARCHAR(100) NOT NULL,
    fecha_expiracion DATE NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,                               
    predeterminado BOOLEAN NOT NULL DEFAULT FALSE,                      
    
    UNIQUE (id_usuario, num_enmascarado),
    
    
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario) 
);

INSERT INTO Metodo_Pago (id_usuario, tipo_metodo, num_enmascarado, nombre_titular, fecha_expiracion, activo, predeterminado) VALUES
(3, 'Credito', '************4567', 'Juan Pérez', '2029-12-01', TRUE, TRUE),
(3, 'PayPal', 'juan.perez@email.com', 'Juan Pérez', '2030-01-01', TRUE, FALSE),
(4, 'Crypto', '************1122', 'Maria Gómez', '2028-06-01', TRUE, TRUE),
(7, 'Debito', '************8899', 'Ana Sánchez', '2026-05-01', FALSE, TRUE), 
(8, 'Crypto', '0x71C...329', 'Jorge Villarreal', '2035-01-01', TRUE, TRUE),
(10, 'Debito', '************9900', 'Roberto Castillo', '2029-03-01', TRUE, TRUE),
(9, 'PayPal', '************3344', 'Elena Díaz', '2027-11-01', TRUE, TRUE),
(4, 'PayPal', '************5566', 'Maria Gómez', '2030-08-01', TRUE, FALSE),
(8, 'Credito', '************7711', 'Jorge Villarreal', '2029-10-01', TRUE, FALSE),
(10, 'Debito', '************2233', 'Roberto Castillo', '2028-04-01', TRUE, FALSE);

#9
CREATE TABLE Session (
    id_session INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    fecha_inicio DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_acceso VARCHAR(45) NOT NULL,
    dispositivo VARCHAR(100),
    navegador VARCHAR(100),
    tipo_sesion ENUM('Web', 'Movil', 'API') NOT NULL, 
    estado ENUM('Activa', 'Cerrada', 'Expirada') NOT NULL,
    mantiene_sesion BOOLEAN NOT NULL DEFAULT FALSE,  
    
    UNIQUE (id_usuario, fecha_inicio),
    
   
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario) 
);

INSERT INTO Session (id_usuario, fecha_inicio, ip_acceso, dispositivo, navegador, tipo_sesion, estado, mantiene_sesion) VALUES
(1, '2026-06-16 08:00:00', '192.168.1.50', 'Lenovo Laptop Windows 11', 'Chrome', 'Web', 'Activa', TRUE),
(2, '2026-06-16 08:15:00', '192.168.1.62', 'Desktop Windows 10', 'Firefox', 'Web', 'Activa', TRUE),
(3, '2026-06-16 10:22:12', '186.15.23.4', 'Samsung S23', 'Chrome Mobile', 'Movil', 'Cerrada', FALSE),
(4, '2026-06-15 14:30:00', '186.15.45.102', 'iPhone 14', 'Safari', 'Movil', 'Expirada', FALSE),
(5, '2026-06-16 07:45:10', '192.168.1.55', 'Lenovo Laptop Windows 11', 'Edge', 'Web', 'Activa', FALSE),
(6, '2026-06-16 11:00:00', '200.87.12.34', 'MacBook Pro', 'Safari', 'Web', 'Activa', TRUE),
(8, '2026-06-16 15:10:25', '181.43.201.8', 'Desktop Windows 11', 'Chrome', 'Web', 'Cerrada', FALSE),
(10, '2026-06-16 18:40:00', '186.15.99.12', 'Xiaomi RedMi', 'Chrome Mobile', 'Movil', 'Activa', TRUE),
(1, '2026-06-16 22:00:00', '192.168.1.50', 'Lenovo Laptop Windows 11', 'DBeaver Client', 'API', 'Activa', FALSE),
(3, '2026-06-16 23:05:00', '186.15.23.4', 'Samsung S23', 'Chrome Mobile', 'Movil', 'Activa', FALSE);

#10 
CREATE TABLE acesso_log (
    id_log INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    id_usuario INT NOT NULL,
    id_session INT NOT NULL,
    fecha_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_origen VARCHAR(45) NOT NULL,
    detalles TEXT,
    resultados ENUM('Exitoso', 'Fallido', 'Bloqueado') NOT NULL, 
    recurso_accedido VARCHAR(255) NOT NULL,
    es_sospechoso BOOLEAN NOT NULL DEFAULT FALSE,             
    
    UNIQUE (id_usuario, id_session, fecha_hora),
    

    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
    FOREIGN KEY (id_session) REFERENCES Session(id_session) 
);
    
 INSERT INTO acesso_log (id_usuario, id_session, fecha_hora, ip_origen, detalles, resultados, recurso_accedido, es_sospechoso) VALUES
(1, 1, '2026-06-16 08:00:05', '192.168.1.50', 'Login exitoso en panel administrativo', 'Exitoso', '/admin/dashboard', FALSE),
(2, 2, '2026-06-16 08:15:02', '192.168.1.62', 'Ingreso a módulo de gestión de contratos', 'Exitoso', '/admin/contratos', FALSE),
(3, 3, '2026-06-16 10:23:00', '186.15.23.4', 'Visualización de última factura emitida', 'Exitoso', '/api/v1/facturas/FAC-2026-001', FALSE),
(4, 4, '2026-06-15 14:31:15', '186.15.45.102', 'Intento de descarga de reporte mensual', 'Exitoso', '/cliente/reportes/marzo', FALSE),
(5, 5, '2026-06-16 07:46:00', '192.168.1.55', 'Apertura de ticket de soporte de red', 'Exitoso', '/soporte/tickets/405', FALSE),
(6, 6, '2026-06-16 11:02:40', '200.87.12.34', 'Auditoría preventiva de tablas de logs', 'Exitoso', '/auditoria/seguridad/logs', FALSE),
(7, 4, '2026-06-16 02:15:00', '190.140.2.1', 'Intento de acceso con cuenta suspendida', 'Bloqueado', '/login', TRUE),
(8, 7, '2026-06-16 15:12:00', '181.43.201.8', 'Actualización de método de pago predeterminado', 'Exitoso', '/perfil/pagos', FALSE),
(10, 8, '2026-06-16 18:42:10', '186.15.99.12', 'Visualización del estado del servicio Faith-Cloud', 'Exitoso', '/servicios/status', FALSE),
(1, 9, '2026-06-16 22:01:00', '192.168.1.50', 'Ejecución de script de inicialización SQL en contenedor', 'Exitoso', 'Database: sistema_db', FALSE);   
