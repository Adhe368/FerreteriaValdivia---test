CREATE DATABASE IF NOT EXISTS FerreteriaValdivia
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE FerreteriaValdivia;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.__EFMigrationsHistory (
    `MigrationId` varchar(150) NOT NULL,
    `ProductVersion` varchar(32) NOT NULL,
    PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

START TRANSACTION;

-- 1. Catálogos base
CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Rol (
    `id_Rol` int NOT NULL AUTO_INCREMENT,
    `Nombre_Rol` varchar(80) NOT NULL,
    PRIMARY KEY (`id_Rol`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Categoria (
    `id_Categoria` int NOT NULL AUTO_INCREMENT,
    `Nombre_categoria` varchar(100) NOT NULL,
    PRIMARY KEY (`id_Categoria`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Proveedor (
    `id_Proveedor` int NOT NULL AUTO_INCREMENT,
    `Nombre` varchar(100) NOT NULL,
    `Telefono` varchar(20) NOT NULL,
    `Ubicacion` varchar(200) NOT NULL,
    PRIMARY KEY (`id_Proveedor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Cliente (
    `id_Cliente` int NOT NULL AUTO_INCREMENT,
    `Nombre` varchar(80) NOT NULL,
    `Telefono` varchar(20) NOT NULL,
    `Direccion` varchar(200) NOT NULL,
    PRIMARY KEY (`id_Cliente`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Entidades dependientes de catálogos
CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Empleado (
    `id_Empleado` int NOT NULL AUTO_INCREMENT,
    `Nombre` varchar(80) NOT NULL,
    `Cargo` varchar(50) NOT NULL,
    `Telefono` varchar(20) NOT NULL,
    `id_Rol` int NULL,
    PRIMARY KEY (`id_Empleado`),
    CONSTRAINT `FK_Empleado_Rol_id_Rol`
        FOREIGN KEY (`id_Rol`) REFERENCES `Rol` (`id_Rol`)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Caja (
    `id_Caja` int NOT NULL AUTO_INCREMENT,
    `Fecha_Apertura` datetime(6) NOT NULL,
    `Monto_Inicial` decimal(18,2) NOT NULL,
    `Monto_Final` decimal(18,2) NULL,
    `id_Empleado` int NOT NULL,
    PRIMARY KEY (`id_Caja`),
    CONSTRAINT `FK_Caja_Empleado_id_Empleado`
        FOREIGN KEY (`id_Empleado`) REFERENCES `Empleado` (`id_Empleado`)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Productos (
    `CodigoProducto` varchar(50) NOT NULL,
    `Nombre_Producto` varchar(100) NOT NULL,
    `PrecioVenta` decimal(18,2) NOT NULL,
    `StockMinimo` int NOT NULL,
    `StockActual` int NOT NULL,
    `id_Categoria` int NULL,
    `id_Proveedor` int NULL,
    PRIMARY KEY (`CodigoProducto`),
    CONSTRAINT `FK_Productos_Categoria_id_Categoria`
        FOREIGN KEY (`id_Categoria`) REFERENCES `Categoria` (`id_Categoria`)
        ON DELETE SET NULL,
    CONSTRAINT `FK_Productos_Proveedor_id_Proveedor`
        FOREIGN KEY (`id_Proveedor`) REFERENCES `Proveedor` (`id_Proveedor`)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Flujo transaccional
CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Venta (
    `id_Venta` int NOT NULL AUTO_INCREMENT,
    `Fecha` datetime(6) NOT NULL,
    `id_Cliente` int NOT NULL,
    `id_Empleado` int NOT NULL,
    `id_Caja` int NOT NULL,
    PRIMARY KEY (`id_Venta`),
    CONSTRAINT `FK_Venta_Caja_id_Caja`
        FOREIGN KEY (`id_Caja`) REFERENCES `Caja` (`id_Caja`)
        ON DELETE RESTRICT,
    CONSTRAINT `FK_Venta_Cliente_id_Cliente`
        FOREIGN KEY (`id_Cliente`) REFERENCES `Cliente` (`id_Cliente`)
        ON DELETE RESTRICT,
    CONSTRAINT `FK_Venta_Empleado_id_Empleado`
        FOREIGN KEY (`id_Empleado`) REFERENCES `Empleado` (`id_Empleado`)
        ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.DetalleVenta (
    `id_DetalleVenta` int NOT NULL AUTO_INCREMENT,
    `id_Venta` int NOT NULL,
    `id_Producto` varchar(50) NOT NULL,
    `Cantidad` int NOT NULL,
    `Precio_Unitario` decimal(18,2) NOT NULL,
    PRIMARY KEY (`id_DetalleVenta`),
    CONSTRAINT `FK_DetalleVenta_Productos_id_Producto`
        FOREIGN KEY (`id_Producto`) REFERENCES `Productos` (`CodigoProducto`)
        ON DELETE RESTRICT,
    CONSTRAINT `FK_DetalleVenta_Venta_id_Venta`
        FOREIGN KEY (`id_Venta`) REFERENCES `Venta` (`id_Venta`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Pago (
    `id_Pago` int NOT NULL AUTO_INCREMENT,
    `Monto` decimal(18,2) NOT NULL,
    `MetodoPago` varchar(50) NOT NULL,
    `Fecha` datetime(6) NOT NULL,
    `id_Venta` int NOT NULL,
    PRIMARY KEY (`id_Pago`),
    CONSTRAINT `FK_Pago_Venta_id_Venta`
        FOREIGN KEY (`id_Venta`) REFERENCES `Venta` (`id_Venta`)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS FerreteriaValdivia.Usuarios (
    `IdUsuario` int NOT NULL AUTO_INCREMENT,
    `IdEmpleado` int NULL,
    `NombreCompleto` varchar(100) NOT NULL,
    `Username` varchar(100) NOT NULL,
    `Activo` tinyint(1) NOT NULL DEFAULT 1,
    `PasswordHash` varchar(255) NOT NULL,
    PRIMARY KEY (`IdUsuario`),
    UNIQUE KEY `IX_Usuarios_Username` (`Username`),
    CONSTRAINT `FK_Usuarios_Empleado_IdEmpleado`
        FOREIGN KEY (`IdEmpleado`) REFERENCES `Empleado` (`id_Empleado`)
        ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO FerreteriaValdivia.__EFMigrationsHistory (`MigrationId`, `ProductVersion`)
VALUES ('20261123173928_InitialMariaDb', '9.0.0');

COMMIT;

DELIMITER $$

-- ==========================================
-- TRIGGERS (ÚNICA VEZ)
-- ==========================================

DROP TRIGGER IF EXISTS FerreteriaValdivia.`trg_validar_stock_antes_venta`$$
CREATE TRIGGER FerreteriaValdivia.`trg_validar_stock_antes_venta`
BEFORE INSERT ON FerreteriaValdivia.`DetalleVenta`
FOR EACH ROW
BEGIN
    DECLARE v_stock_actual INT;

    SELECT `StockActual`
    INTO v_stock_actual
    FROM FerreteriaValdivia.`Productos`
    WHERE `CodigoProducto` = NEW.`id_Producto`;

    IF v_stock_actual IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El producto especificado no existe.';
    ELSEIF v_stock_actual < NEW.`Cantidad` THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Stock insuficiente para realizar la venta.';
    END IF;
END$$

DROP TRIGGER IF EXISTS FerreteriaValdivia.`trg_descontar_stock_despues_venta`$$
CREATE TRIGGER FerreteriaValdivia.`trg_descontar_stock_despues_venta`
AFTER INSERT ON FerreteriaValdivia.`DetalleVenta`
FOR EACH ROW
BEGIN
    UPDATE FerreteriaValdivia.`Productos`
    SET `StockActual` = `StockActual` - NEW.`Cantidad`
    WHERE `CodigoProducto` = NEW.`id_Producto`;
END$$

DROP TRIGGER IF EXISTS FerreteriaValdivia.`trg_restaurar_stock_eliminar_detalle`$$
CREATE TRIGGER FerreteriaValdivia.`trg_restaurar_stock_eliminar_detalle`
AFTER DELETE ON FerreteriaValdivia.`DetalleVenta`
FOR EACH ROW
BEGIN
    UPDATE FerreteriaValdivia.`Productos`
    SET `StockActual` = `StockActual` + OLD.`Cantidad`
    WHERE `CodigoProducto` = OLD.`id_Producto`;
END$$

-- ==========================================
-- PROCEDIMIENTOS ALMACENADOS (ÚNICA VEZ)
-- ==========================================

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_RegistrarVentaCompleta`$$
CREATE PROCEDURE FerreteriaValdivia.`sp_RegistrarVentaCompleta`(
    IN p_id_Cliente INT,
    IN p_id_Empleado INT,
    IN p_id_Caja INT,
    IN p_id_Producto VARCHAR(50),
    IN p_Cantidad INT,
    IN p_Precio_Unitario DECIMAL(18,2),
    IN p_MetodoPago VARCHAR(50),
    IN p_Monto_Pago DECIMAL(18,2)
)
BEGIN
    DECLARE v_id_Venta INT;
    DECLARE v_Ahora DATETIME(6);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    SET v_Ahora = NOW(6);

    START TRANSACTION;
        INSERT INTO FerreteriaValdivia.`Venta` (`Fecha`, `id_Cliente`, `id_Empleado`, `id_Caja`)
        VALUES (v_Ahora, p_id_Cliente, p_id_Empleado, p_id_Caja);

        SET v_id_Venta = LAST_INSERT_ID();

        INSERT INTO FerreteriaValdivia.`DetalleVenta` (`id_Venta`, `id_Producto`, `Cantidad`, `Precio_Unitario`)
        VALUES (v_id_Venta, p_id_Producto, p_Cantidad, p_Precio_Unitario);

        INSERT INTO FerreteriaValdivia.`Pago` (`Monto`, `MetodoPago`, `Fecha`, `id_Venta`)
        VALUES (p_Monto_Pago, p_MetodoPago, v_Ahora, v_id_Venta);
    COMMIT;
END$$

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_ProductosReposicion`$$
CREATE PROCEDURE FerreteriaValdivia.`sp_ProductosReposicion`()
BEGIN
    SELECT
        p.`CodigoProducto`,
        p.`Nombre_Producto`,
        c.`Nombre_categoria` AS `Categoria`,
        p.`StockActual`,
        p.`StockMinimo`,
        (p.`StockMinimo` - p.`StockActual`) AS `Faltante`
    FROM FerreteriaValdivia.`Productos` p
    LEFT JOIN FerreteriaValdivia.`Categoria` c ON p.`id_Categoria` = c.`id_Categoria`
    WHERE p.`StockActual` <= p.`StockMinimo`
    ORDER BY `Faltante` DESC;
END$$

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_EstadisticaMontosVenta`$$
CREATE PROCEDURE FerreteriaValdivia.`sp_EstadisticaMontosVenta`()
BEGIN
    DECLARE v_total_detalles INT DEFAULT 0;
    DECLARE v_recaudacion DECIMAL(18,2) DEFAULT 0;
    DECLARE v_media DECIMAL(18,4) DEFAULT 0;
    DECLARE v_minimo DECIMAL(18,2) DEFAULT 0;
    DECLARE v_maximo DECIMAL(18,2) DEFAULT 0;
    DECLARE v_rango DECIMAL(18,2) DEFAULT 0;
    DECLARE v_varianza DECIMAL(18,4) DEFAULT 0;
    DECLARE v_desviacion DECIMAL(18,4) DEFAULT 0;
    DECLARE v_cv DECIMAL(18,4) DEFAULT 0;

    SELECT
        COUNT(*),
        COALESCE(SUM(`Cantidad` * `Precio_Unitario`), 0),
        COALESCE(AVG(`Cantidad` * `Precio_Unitario`), 0),
        COALESCE(MIN(`Cantidad` * `Precio_Unitario`), 0),
        COALESCE(MAX(`Cantidad` * `Precio_Unitario`), 0)
    INTO
        v_total_detalles,
        v_recaudacion,
        v_media,
        v_minimo,
        v_maximo
    FROM FerreteriaValdivia.`DetalleVenta`;

    SET v_rango = v_maximo - v_minimo;

    IF v_total_detalles > 1 THEN
        SELECT
            COALESCE(SUM(POW((`Cantidad` * `Precio_Unitario`) - v_media, 2)) / (v_total_detalles - 1), 0)
        INTO v_varianza
        FROM FerreteriaValdivia.`DetalleVenta`;

        SET v_desviacion = SQRT(v_varianza);
    END IF;

    IF v_media <> 0 THEN
        SET v_cv = (v_desviacion / v_media) * 100;
    END IF;

    SELECT
        v_total_detalles AS `TotalDetalles`,
        ROUND(v_recaudacion, 2) AS `RecaudacionTotal`,
        ROUND(v_media, 2) AS `Media`,
        ROUND(v_minimo, 2) AS `Minimo`,
        ROUND(v_maximo, 2) AS `Maximo`,
        ROUND(v_rango, 2) AS `Rango`,
        ROUND(v_varianza, 4) AS `VarianzaMuestral`,
        ROUND(v_desviacion, 4) AS `DesviacionEstandar`,
        ROUND(v_cv, 2) AS `CoeficienteVariacion`;
END$$

DELIMITER ;

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_FrecuenciaCategorias`;
CREATE PROCEDURE FerreteriaValdivia.`sp_FrecuenciaCategorias`()
SELECT
    COALESCE(c.`Nombre_categoria`, 'Sin categoría') AS `Categoria`,
    COUNT(dv.`id_DetalleVenta`) AS `fi`,
    CASE
        WHEN (SELECT COUNT(*) FROM FerreteriaValdivia.`DetalleVenta`) = 0 THEN 0
        ELSE ROUND(COUNT(dv.`id_DetalleVenta`) / (SELECT COUNT(*) FROM FerreteriaValdivia.`DetalleVenta`), 4)
    END AS `hi`,
    CASE
        WHEN (SELECT COUNT(*) FROM FerreteriaValdivia.`DetalleVenta`) = 0 THEN 0
        ELSE ROUND((COUNT(dv.`id_DetalleVenta`) / (SELECT COUNT(*) FROM FerreteriaValdivia.`DetalleVenta`)) * 100, 2)
    END AS `Porcentaje`
FROM FerreteriaValdivia.`DetalleVenta` dv
INNER JOIN FerreteriaValdivia.`Productos` p ON dv.`id_Producto` = p.`CodigoProducto`
LEFT JOIN FerreteriaValdivia.`Categoria` c ON p.`id_Categoria` = c.`id_Categoria`
GROUP BY c.`id_Categoria`, c.`Nombre_categoria`
ORDER BY `fi` DESC;

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_Est_FrecuenciaPagos`;
CREATE PROCEDURE FerreteriaValdivia.`sp_Est_FrecuenciaPagos`()
SELECT
    `MetodoPago`,
    COUNT(*) AS `fi`,
    CASE
        WHEN (SELECT COUNT(*) FROM FerreteriaValdivia.`Pago`) = 0 THEN 0
        ELSE ROUND(COUNT(*) / (SELECT COUNT(*) FROM FerreteriaValdivia.`Pago`), 4)
    END AS `hi`,
    CASE
        WHEN (SELECT COUNT(*) FROM FerreteriaValdivia.`Pago`) = 0 THEN 0
        ELSE ROUND((COUNT(*) / (SELECT COUNT(*) FROM FerreteriaValdivia.`Pago`)) * 100, 2)
    END AS `Porcentaje`,
    COALESCE(SUM(`Monto`), 0) AS `TotalBs`,
    COALESCE(AVG(`Monto`), 0) AS `PromedioBs`
FROM FerreteriaValdivia.`Pago`
GROUP BY `MetodoPago`
ORDER BY `fi` DESC;

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_Est_RecaudacionDiaria`;
CREATE PROCEDURE FerreteriaValdivia.`sp_Est_RecaudacionDiaria`()
SELECT
    DATE(`Fecha`) AS `Dia`,
    SUM(`Monto`) AS `RecaudacionDia`
FROM FerreteriaValdivia.`Pago`
GROUP BY DATE(`Fecha`)
ORDER BY `Dia` ASC;

DROP PROCEDURE IF EXISTS FerreteriaValdivia.`sp_Est_DemandaPorHora`;
CREATE PROCEDURE FerreteriaValdivia.`sp_Est_DemandaPorHora`()
SELECT
    HOUR(v.`Fecha`) AS `Hora`,
    COUNT(DISTINCT v.`id_Venta`) AS `TotalVentasHora`
FROM FerreteriaValdivia.`Venta` v
GROUP BY HOUR(v.`Fecha`)
ORDER BY `Hora` ASC;

-- ==========================================
-- DATOS INICIALES (10 REGISTROS POR TABLA)
-- ==========================================

START TRANSACTION;

INSERT IGNORE INTO FerreteriaValdivia.`Rol` (`id_Rol`, `Nombre_Rol`) VALUES
(1, 'Administrador'),
(2, 'Cajero'),
(3, 'Vendedor'),
(4, 'Almacenero'),
(5, 'Supervisor'),
(6, 'Contador'),
(7, 'Auxiliar de Caja'),
(8, 'Jefe de Inventario'),
(9, 'Atención al Cliente'),
(10, 'Soporte');

INSERT IGNORE INTO FerreteriaValdivia.`Categoria` (`id_Categoria`, `Nombre_categoria`) VALUES
(1, 'Herramientas Manuales'),
(2, 'Herramientas Eléctricas'),
(3, 'Ferretería General'),
(4, 'Plomería y Tuberías'),
(5, 'Electricidad e Iluminación'),
(6, 'Pinturas y Acabados'),
(7, 'Construcción y Cemento'),
(8, 'Seguridad Industrial'),
(9, 'Tornillería y Anclajes'),
(10, 'Jardinería y Riego');

INSERT IGNORE INTO FerreteriaValdivia.`Proveedor` (`id_Proveedor`, `Nombre`, `Telefono`, `Ubicacion`) VALUES
(1, 'Distribuidora Andina S.R.L.', '70112201', 'Av. Montes #450, La Paz'),
(2, 'Importadora del Sur', '70112202', 'Calle Illampu #812, La Paz'),
(3, 'Ferretería Mayorista Illimani', '70112203', 'Av. Camacho #120, La Paz'),
(4, 'Tuberías y PVC Pacífico', '70112204', 'Zona Alto Obrajes, Calle 4'),
(5, 'ElectroLuz Bolivia', '70112205', 'Av. Mariscal Santa Cruz #610'),
(6, 'Pinturas y Barnices Murillo', '70112206', 'Av. Busch #930, Miraflores'),
(7, 'Aceros y Perfiles Paceños', '70112207', 'Zona Villa Fátima, Av. Las Américas'),
(8, 'Seguridad Total Industrial', '70112208', 'Calle Mercado #305, Centro'),
(9, 'Fijaciones y Pernos del Norte', '70112209', 'Av. 6 de Agosto #2100'),
(10, 'AgroRiego y Jardín', '70112210', 'Av. Ballivián #775, Calacoto');

INSERT IGNORE INTO FerreteriaValdivia.`Cliente` (`id_Cliente`, `Nombre`, `Telefono`, `Direccion`) VALUES
(1, 'Carlos Mendoza Quispe', '72031001', 'Sopocachi, Calle Sánchez Lima #142'),
(2, 'María Elena Mamani Condori', '72031002', 'Miraflores, Av. Saavedra #510'),
(3, 'Luis Alberto Vargas Tapia', '72031003', 'Obrajes, Calle 14 #28'),
(4, 'Ana Lucía Flores Huanca', '72031004', 'Achumani, Calle 22 #95'),
(5, 'Jorge Enrique Paco Choque', '72031005', 'San Pedro, Plaza Sucre #18'),
(6, 'Valeria Sofía Guzmán Pinto', '72031006', 'Calacoto, Calle 12 #304'),
(7, 'Diego Armando Ríos Laura', '72031007', 'Villa Pabón, Calle Murillo #64'),
(8, 'Patricia Roxana Calle Nina', '72031008', 'Tembladerani, Av. Buenos Aires #412'),
(9, 'Fernando José Tarqui Limachi', '72031009', 'Cota Cota, Calle 35 #110'),
(10, 'Sandra Milena Apaza Ticona', '72031010', 'Irpavi, Calle 8 #56');

INSERT IGNORE INTO FerreteriaValdivia.`Empleado` (`id_Empleado`, `Nombre`, `Cargo`, `Telefono`, `id_Rol`) VALUES
(1, 'Rodrigo Silva', 'Administrador General', '76540001', 1),
(2, 'Camila Torrez', 'Cajera Principal', '76540002', 2),
(3, 'Mateo Quisbert', 'Vendedor de Mostrador', '76540003', 3),
(4, 'Lucía Condori', 'Encargada de Almacén', '76540004', 4),
(5, 'Sebastián Mamani', 'Supervisor de Turno', '76540005', 5),
(6, 'Natalia Mendoza', 'Contadora', '76540006', 6),
(7, 'Bruno Huanca', 'Auxiliar de Caja', '76540007', 7),
(8, 'Andrea Choque', 'Jefa de Inventario', '76540008', 8),
(9, 'Gabriel Vargas', 'Asesor Técnico', '76540009', 9),
(10, 'Daniela Pinto', 'Soporte de Sistema', '76540010', 10);

INSERT IGNORE INTO FerreteriaValdivia.`Caja` (`id_Caja`, `Fecha_Apertura`, `Monto_Inicial`, `Monto_Final`, `id_Empleado`) VALUES
(1, '2026-12-01 08:00:00.000000', 500.00, 1450.00, 2),
(2, '2026-12-01 14:00:00.000000', 400.00, 980.00, 7),
(3, '2026-12-02 08:00:00.000000', 500.00, 1620.00, 2),
(4, '2026-12-02 14:00:00.000000', 350.00, 890.00, 7),
(5, '2026-12-03 08:00:00.000000', 600.00, NULL, 2),
(6, '2026-11-28 08:30:00.000000', 500.00, 1210.00, 2),
(7, '2026-11-28 14:30:00.000000', 300.00, 760.00, 7),
(8, '2026-11-29 08:15:00.000000', 500.00, 1340.00, 2),
(9, '2026-11-30 08:00:00.000000', 500.00, 1510.00, 2),
(10, '2026-11-30 14:00:00.000000', 400.00, 1025.00, 7);

INSERT IGNORE INTO FerreteriaValdivia.`Productos` (`CodigoProducto`, `Nombre_Producto`, `PrecioVenta`, `StockMinimo`, `StockActual`, `id_Categoria`, `id_Proveedor`) VALUES
('PRD-001', 'Martillo de Una 16oz Mango Fibra', 45.00, 10, 35, 1, 1),
('PRD-002', 'Taladro Percutor 650W 1-2 pulg', 320.00, 5, 14, 2, 2),
('PRD-003', 'Cinta Metrica 5m Profesional', 28.00, 15, 40, 1, 3),
('PRD-004', 'Tubo PVC 1-2 pulg x 6m Clase Pesada', 35.00, 20, 60, 4, 4),
('PRD-005', 'Cable Electrico THW 12 AWG Rollo 100m', 210.00, 8, 22, 5, 5),
('PRD-006', 'Pintura Latex Lavable Blanco Galon', 115.00, 10, 28, 6, 6),
('PRD-007', 'Cemento Portland IP Bolsa 50kg', 58.00, 30, 95, 7, 7),
('PRD-008', 'Casco de Seguridad Industrial Amarillo', 38.00, 12, 10, 8, 8),
('PRD-009', 'Caja Pernos Hexagono 3-8 pulg x 100u', 52.00, 10, 8, 9, 9),
('PRD-010', 'Manguera Reforzada 1-2 pulg Rollo 30m', 95.00, 6, 5, 10, 10);

INSERT IGNORE INTO FerreteriaValdivia.`Venta` (`id_Venta`, `Fecha`, `id_Cliente`, `id_Empleado`, `id_Caja`) VALUES
(1, '2026-12-01 09:15:00.000000', 1, 3, 1),
(2, '2026-12-01 10:40:00.000000', 2, 3, 1),
(3, '2026-12-01 15:20:00.000000', 3, 9, 2),
(4, '2026-12-02 09:50:00.000000', 4, 3, 3),
(5, '2026-12-02 11:30:00.000000', 5, 3, 3),
(6, '2026-12-02 16:10:00.000000', 6, 9, 4),
(7, '2026-12-03 08:45:00.000000', 7, 3, 5),
(8, '2026-12-03 10:15:00.000000', 8, 3, 5),
(9, '2026-12-03 12:05:00.000000', 9, 9, 5),
(10, '2026-12-03 13:25:00.000000', 10, 3, 5);

INSERT IGNORE INTO FerreteriaValdivia.`DetalleVenta` (`id_DetalleVenta`, `id_Venta`, `id_Producto`, `Cantidad`, `Precio_Unitario`) VALUES
(1, 1, 'PRD-001', 2, 45.00),
(2, 2, 'PRD-002', 1, 320.00),
(3, 3, 'PRD-003', 3, 28.00),
(4, 4, 'PRD-004', 4, 35.00),
(5, 5, 'PRD-005', 1, 210.00),
(6, 6, 'PRD-006', 2, 115.00),
(7, 7, 'PRD-007', 5, 58.00),
(8, 8, 'PRD-008', 2, 38.00),
(9, 9, 'PRD-009', 1, 52.00),
(10, 10, 'PRD-010', 1, 95.00);

INSERT IGNORE INTO FerreteriaValdivia.`Pago` (`id_Pago`, `Monto`, `MetodoPago`, `Fecha`, `id_Venta`) VALUES
(1, 90.00, 'Efectivo', '2026-12-01 09:16:00.000000', 1),
(2, 320.00, 'QR', '2026-12-01 10:41:00.000000', 2),
(3, 84.00, 'Efectivo', '2026-12-01 15:21:00.000000', 3),
(4, 140.00, 'Transferencia', '2026-12-02 09:51:00.000000', 4),
(5, 210.00, 'QR', '2026-12-02 11:31:00.000000', 5),
(6, 230.00, 'Efectivo', '2026-12-02 16:11:00.000000', 6),
(7, 290.00, 'Tarjeta', '2026-12-03 08:46:00.000000', 7),
(8, 76.00, 'QR', '2026-12-03 10:16:00.000000', 8),
(9, 52.00, 'Efectivo', '2026-12-03 12:06:00.000000', 9),
(10, 95.00, 'QR', '2026-12-03 13:26:00.000000', 10);

INSERT IGNORE INTO FerreteriaValdivia.`Usuarios` (`IdUsuario`, `IdEmpleado`, `NombreCompleto`, `Username`, `Activo`, `PasswordHash`) VALUES
(1, 1, 'Rodrigo Silva', 'rodrigo.silva@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567890=='),
(2, 2, 'Camila Torrez', 'camila.torrez@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567891=='),
(3, 3, 'Mateo Quisbert', 'mateo.quisbert@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567892=='),
(4, 4, 'Lucía Condori', 'lucia.condori@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567893=='),
(5, 5, 'Sebastián Mamani', 'sebastian.mamani@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567894=='),
(6, 6, 'Natalia Mendoza', 'natalia.mendoza@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567895=='),
(7, 7, 'Bruno Huanca', 'bruno.huanca@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567896=='),
(8, 8, 'Andrea Choque', 'andrea.choque@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567897=='),
(9, 9, 'Gabriel Vargas', 'gabriel.vargas@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567898=='),
(10, 10, 'Daniela Pinto', 'daniela.pinto@ferreteria.com', 1, 'AQAAAAIAAYagAAAAEHashInicialDemo1234567899==');

COMMIT;