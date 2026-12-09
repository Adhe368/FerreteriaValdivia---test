CREATE DATABASE IF NOT EXISTS `ferreteriavaldivia`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `ferreteriavaldivia`;

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = 'NO_AUTO_VALUE_ON_ZERO';

DROP TABLE IF EXISTS `__efmigrationshistory`;
CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `__efmigrationshistory` VALUES
('20261123173928_InitialMariaDb','9.0.0');

DROP TABLE IF EXISTS `rol`;
CREATE TABLE `rol` (
  `id_Rol` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre_Rol` varchar(80) NOT NULL,
  PRIMARY KEY (`id_Rol`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `rol` VALUES
(1,'Administrador'),
(2,'Cajero'),
(3,'Vendedor'),
(4,'Almacenero'),
(5,'Supervisor'),
(6,'Contador'),
(7,'Auxiliar de Caja'),
(8,'Jefe de Inventario'),
(9,'Atención al Cliente'),
(10,'Soporte');

DROP TABLE IF EXISTS `categoria`;
CREATE TABLE `categoria` (
  `id_Categoria` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre_categoria` varchar(100) NOT NULL,
  PRIMARY KEY (`id_Categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `categoria` VALUES
(1,'Herramientas Manuales'),
(2,'Herramientas Eléctricas'),
(3,'Ferretería General'),
(4,'Plomería y Tuberías'),
(5,'Electricidad e Iluminación'),
(6,'Pinturas y Acabados'),
(7,'Construcción y Cemento'),
(8,'Seguridad Industrial'),
(9,'Tornillería y Anclajes'),
(10,'Jardinería y Riego');

DROP TABLE IF EXISTS `proveedor`;
CREATE TABLE `proveedor` (
  `id_Proveedor` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(100) NOT NULL,
  `Telefono` varchar(20) NOT NULL,
  `Ubicacion` varchar(200) NOT NULL,
  PRIMARY KEY (`id_Proveedor`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `proveedor` VALUES
(1,'Distribuidora Andina S.R.L.','70112201','Av. Montes #450, La Paz'),
(2,'Importadora del Sur','70112202','Calle Illampu #812, La Paz'),
(3,'Ferretería Mayorista Illimani','70112203','Av. Camacho #120, La Paz'),
(4,'Tuberías y PVC Pacífico','70112204','Zona Alto Obrajes, Calle 4'),
(5,'ElectroLuz Bolivia','70112205','Av. Mariscal Santa Cruz #610'),
(6,'Pinturas y Barnices Murillo','70112206','Av. Busch #930, Miraflores'),
(7,'Aceros y Perfiles Paceños','70112207','Zona Villa Fátima, Av. Las Américas'),
(8,'Seguridad Total Industrial','70112208','Calle Mercado #305, Centro'),
(9,'Fijaciones y Pernos del Norte','70112209','Av. 6 de Agosto #2100'),
(10,'AgroRiego y Jardín','70112210','Av. Ballivián #775, Calacoto');

DROP TABLE IF EXISTS `cliente`;
CREATE TABLE `cliente` (
  `id_Cliente` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(80) NOT NULL,
  `Telefono` varchar(20) NOT NULL,
  `Direccion` varchar(200) NOT NULL,
  PRIMARY KEY (`id_Cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `cliente` VALUES
(1,'Carlos Mendoza Quispe','72031001','Sopocachi, Calle Sánchez Lima #142'),
(2,'María Elena Mamani Condori','72031002','Miraflores, Av. Saavedra #510'),
(3,'Luis Alberto Vargas Tapia','72031003','Obrajes, Calle 14 #28'),
(4,'Ana Lucía Flores Huanca','72031004','Achumani, Calle 22 #95'),
(5,'Jorge Enrique Paco Choque','72031005','San Pedro, Plaza Sucre #18'),
(6,'Valeria Sofía Guzmán Pinto','72031006','Calacoto, Calle 12 #304'),
(7,'Diego Armando Ríos Laura','72031007','Villa Pabón, Calle Murillo #64'),
(8,'Patricia Roxana Calle Nina','72031008','Tembladerani, Av. Buenos Aires #412'),
(9,'Fernando José Tarqui Limachi','72031009','Cota Cota, Calle 35 #110'),
(10,'Sandra Milena Apaza Ticona','72031010','Irpavi, Calle 8 #56');

DROP TABLE IF EXISTS `empleado`;
CREATE TABLE `empleado` (
  `id_Empleado` int(11) NOT NULL AUTO_INCREMENT,
  `Nombre` varchar(80) NOT NULL,
  `Cargo` varchar(50) NOT NULL,
  `Telefono` varchar(20) NOT NULL,
  `id_Rol` int(11) DEFAULT NULL,
  PRIMARY KEY (`id_Empleado`),
  KEY `FK_Empleado_Rol_id_Rol` (`id_Rol`),
  CONSTRAINT `FK_Empleado_Rol_id_Rol` FOREIGN KEY (`id_Rol`) REFERENCES `rol` (`id_Rol`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `empleado` VALUES
(1,'Rodrigo Silva','Administrador General','76540001',1),
(2,'Camila Torrez','Cajera Principal','76540002',2),
(3,'Mateo Quisbert','Vendedor de Mostrador','76540003',3),
(4,'Lucía Condori','Encargada de Almacén','76540004',4),
(5,'Sebastián Mamani','Supervisor de Turno','76540005',5),
(6,'Natalia Mendoza','Contadora','76540006',6),
(7,'Bruno Huanca','Auxiliar de Caja','76540007',7),
(8,'Andrea Choque','Jefa de Inventario','76540008',8),
(9,'Gabriel Vargas','Asesor Técnico','76540009',9),
(10,'Daniela Pinto','Soporte de Sistema','76540010',10);

DROP TABLE IF EXISTS `caja`;
CREATE TABLE `caja` (
  `id_Caja` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha_Apertura` datetime(6) NOT NULL,
  `Monto_Inicial` decimal(18,2) NOT NULL,
  `Monto_Final` decimal(18,2) DEFAULT NULL,
  `id_Empleado` int(11) NOT NULL,
  PRIMARY KEY (`id_Caja`),
  KEY `FK_Caja_Empleado_id_Empleado` (`id_Empleado`),
  CONSTRAINT `FK_Caja_Empleado_id_Empleado` FOREIGN KEY (`id_Empleado`) REFERENCES `empleado` (`id_Empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `caja` VALUES
(1,'2026-12-01 08:00:00.000000',500.00,1450.00,2),
(2,'2026-12-01 14:00:00.000000',400.00,980.00,7),
(3,'2026-12-02 08:00:00.000000',500.00,1620.00,2),
(4,'2026-12-02 14:00:00.000000',350.00,890.00,7),
(5,'2026-12-03 08:00:00.000000',600.00,NULL,2),
(6,'2026-11-28 08:30:00.000000',500.00,1210.00,2),
(7,'2026-11-28 14:30:00.000000',300.00,760.00,7),
(8,'2026-11-29 08:15:00.000000',500.00,1340.00,2),
(9,'2026-11-30 08:00:00.000000',500.00,1510.00,2),
(10,'2026-11-30 14:00:00.000000',400.00,1025.00,7);

DROP TABLE IF EXISTS `productos`;
CREATE TABLE `productos` (
  `CodigoProducto` varchar(50) NOT NULL,
  `Nombre_Producto` varchar(100) NOT NULL,
  `PrecioVenta` decimal(18,2) NOT NULL,
  `StockMinimo` int(11) NOT NULL,
  `StockActual` int(11) NOT NULL,
  `id_Categoria` int(11) DEFAULT NULL,
  `id_Proveedor` int(11) DEFAULT NULL,
  PRIMARY KEY (`CodigoProducto`),
  KEY `FK_Productos_Categoria_id_Categoria` (`id_Categoria`),
  KEY `FK_Productos_Proveedor_id_Proveedor` (`id_Proveedor`),
  CONSTRAINT `FK_Productos_Categoria_id_Categoria` FOREIGN KEY (`id_Categoria`) REFERENCES `categoria` (`id_Categoria`) ON DELETE SET NULL,
  CONSTRAINT `FK_Productos_Proveedor_id_Proveedor` FOREIGN KEY (`id_Proveedor`) REFERENCES `proveedor` (`id_Proveedor`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `productos` VALUES
('PRD-001','Martillo de Una 16oz Mango Fibra',45.00,10,33,1,1),
('PRD-002','Taladro Percutor 650W 1-2 pulg',320.00,5,13,2,2),
('PRD-003','Cinta Metrica 5m Profesional',28.00,15,37,1,3),
('PRD-004','Tubo PVC 1-2 pulg x 6m Clase Pesada',35.00,20,56,4,4),
('PRD-005','Cable Electrico THW 12 AWG Rollo 100m',210.00,8,21,5,5),
('PRD-006','Pintura Latex Lavable Blanco Galon',115.00,10,26,6,6),
('PRD-007','Cemento Portland IP Bolsa 50kg',58.00,30,90,7,7),
('PRD-008','Casco de Seguridad Industrial Amarillo',38.00,12,8,8,8),
('PRD-009','Caja Pernos Hexagono 3-8 pulg x 100u',52.00,10,7,9,9),
(10,'Manguera Reforzada 1-2 pulg Rollo 30m',95.00,6,4,10,10);

DROP TABLE IF EXISTS `venta`;
CREATE TABLE `venta` (
  `id_Venta` int(11) NOT NULL AUTO_INCREMENT,
  `Fecha` datetime(6) NOT NULL,
  `id_Cliente` int(11) NOT NULL,
  `id_Empleado` int(11) NOT NULL,
  `id_Caja` int(11) NOT NULL,
  PRIMARY KEY (`id_Venta`),
  KEY `FK_Venta_Caja_id_Caja` (`id_Caja`),
  KEY `FK_Venta_Cliente_id_Cliente` (`id_Cliente`),
  KEY `FK_Venta_Empleado_id_Empleado` (`id_Empleado`),
  CONSTRAINT `FK_Venta_Caja_id_Caja` FOREIGN KEY (`id_Caja`) REFERENCES `caja` (`id_Caja`),
  CONSTRAINT `FK_Venta_Cliente_id_Cliente` FOREIGN KEY (`id_Cliente`) REFERENCES `cliente` (`id_Cliente`),
  CONSTRAINT `FK_Venta_Empleado_id_Empleado` FOREIGN KEY (`id_Empleado`) REFERENCES `empleado` (`id_Empleado`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `venta` VALUES
(1,'2026-12-01 09:15:00.000000',1,3,1),
(2,'2026-12-01 10:40:00.000000',2,3,1),
(3,'2026-12-01 15:20:00.000000',3,9,2),
(4,'2026-12-02 09:50:00.000000',4,3,3),
(5,'2026-12-02 11:30:00.000000',5,3,3),
(6,'2026-12-02 16:10:00.000000',6,9,4),
(7,'2026-12-03 08:45:00.000000',7,3,5),
(8,'2026-12-03 10:15:00.000000',8,3,5),
(9,'2026-12-03 12:05:00.000000',9,9,5),
(10,'2026-12-03 13:25:00.000000',10,3,5);

DROP TABLE IF EXISTS `detalleventa`;
CREATE TABLE `detalleventa` (
  `id_DetalleVenta` int(11) NOT NULL AUTO_INCREMENT,
  `id_Venta` int(11) NOT NULL,
  `id_Producto` varchar(50) NOT NULL,
  `Cantidad` int(11) NOT NULL,
  `Precio_Unitario` decimal(18,2) NOT NULL,
  PRIMARY KEY (`id_DetalleVenta`),
  KEY `FK_DetalleVenta_Productos_id_Producto` (`id_Producto`),
  KEY `FK_DetalleVenta_Venta_id_Venta` (`id_Venta`),
  CONSTRAINT `FK_DetalleVenta_Productos_id_Producto` FOREIGN KEY (`id_Producto`) REFERENCES `productos` (`CodigoProducto`),
  CONSTRAINT `FK_DetalleVenta_Venta_id_Venta` FOREIGN KEY (`id_Venta`) REFERENCES `venta` (`id_Venta`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `detalleventa` VALUES
(1,1,'PRD-001',2,45.00),
(2,2,'PRD-002',1,320.00),
(3,3,'PRD-003',3,28.00),
(4,4,'PRD-004',4,35.00),
(5,5,'PRD-005',1,210.00),
(6,6,'PRD-006',2,115.00),
(7,7,'PRD-007',5,58.00),
(8,8,'PRD-008',2,38.00),
(9,9,'PRD-009',1,52.00),
(10,10,'PRD-010',1,95.00);

DROP TABLE IF EXISTS `pago`;
CREATE TABLE `pago` (
  `id_Pago` int(11) NOT NULL AUTO_INCREMENT,
  `Monto` decimal(18,2) NOT NULL,
  `MetodoPago` varchar(50) NOT NULL,
  `Fecha` datetime(6) NOT NULL,
  `id_Venta` int(11) NOT NULL,
  PRIMARY KEY (`id_Pago`),
  KEY `FK_Pago_Venta_id_Venta` (`id_Venta`),
  CONSTRAINT `FK_Pago_Venta_id_Venta` FOREIGN KEY (`id_Venta`) REFERENCES `venta` (`id_Venta`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `pago` VALUES
(1,90.00,'Efectivo','2026-12-01 09:16:00.000000',1),
(2,320.00,'QR','2026-12-01 10:41:00.000000',2),
(3,84.00,'Efectivo','2026-12-01 15:21:00.000000',3),
(4,140.00,'Transferencia','2026-12-02 09:51:00.000000',4),
(5,210.00,'QR','2026-12-02 11:31:00.000000',5),
(6,230.00,'Efectivo','2026-12-02 16:11:00.000000',6),
(7,290.00,'Tarjeta','2026-12-03 08:46:00.000000',7),
(8,76.00,'QR','2026-12-03 10:16:00.000000',8),
(9,52.00,'Efectivo','2026-12-03 12:06:00.000000',9),
(10,95.00,'QR','2026-12-03 13:26:00.000000',10);

DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE `usuarios` (
  `IdUsuario` int(11) NOT NULL AUTO_INCREMENT,
  `IdEmpleado` int(11) DEFAULT NULL,
  `NombreCompleto` varchar(100) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Activo` tinyint(1) NOT NULL DEFAULT 1,
  `PasswordHash` varchar(255) NOT NULL,
  PRIMARY KEY (`IdUsuario`),
  UNIQUE KEY `IX_Usuarios_Username` (`Username`),
  KEY `FK_Usuarios_Empleado_IdEmpleado` (`IdEmpleado`),
  CONSTRAINT `FK_Usuarios_Empleado_IdEmpleado` FOREIGN KEY (`IdEmpleado`) REFERENCES `empleado` (`id_Empleado`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `usuarios` VALUES
(1,1,'Rodrigo Silva','rodrigo.silva@ferreteria.com',1,'AQAAAAIAAYagAAAAEMQmHmVbTDWcakhEdxrq1D6erdxwfCKWSvwviK2eK/atkF1u5a40Z9Rkrea2dsI+Lg=='),
(2,2,'Camila Torrez','camila.torrez@ferreteria.com',1,'AQAAAAIAAYagAAAAEPbITGzQWdXEgOu408HKjPfuJLqw2/YCCmnvXa8VlLSw1+x32z/3immv4m4z4QbLZg=='),
(3,3,'Mateo Quisbert','mateo.quisbert@ferreteria.com',1,'AQAAAAIAAYagAAAAEE1H3roUSPEjQ+842gpQ+q5tvZUE1LO+B7KsGf6Zy1OvLfZU7/ILfuPseU8lHFc5DQ=='),
(4,4,'Lucía Condori','lucía.condori@ferreteria.com',1,'AQAAAAIAAYagAAAAEG0x7j2rhuEMMZ38tf26xVnumHG+8P3C+WKnBg54bf5qbpcb4M8xCnKK+8BfaDjbgw=='),
(5,5,'Sebastián Mamani','sebastián.mamani@ferreteria.com',1,'AQAAAAIAAYagAAAAEF/9JOLNGkKapi24RTIWOLUDdQhB0E1vuWQLAMDQroLyb55nhm9hcqKT5/aHziWSFw=='),
(6,6,'Natalia Mendoza','natalia.mendoza@ferreteria.com',1,'AQAAAAIAAYagAAAAEIEnc1xyw7vGx2sBxLY7rVSTpuE4mVN/1scU5wa4XxJPEoHq2u08yycBwGF7F2WHsg=='),
(7,7,'Bruno Huanca','bruno.huanca@ferreteria.com',1,'AQAAAAIAAYagAAAAELFmpdTOANpj2DoIWkNQAYEo69Rv8bkYlwhSYyCzBeTgA71kNXx7chcO7Xg36EyPRg=='),
(8,8,'Andrea Choque','andrea.choque@ferreteria.com',1,'AQAAAAIAAYagAAAAELvLe2Ifn41tpW1z7tIL1v3krp0CFuYj3SAeN1QTU+VytSsMXmeSS/NVElJ8ShgqnA=='),
(9,9,'Gabriel Vargas','gabriel.vargas@ferreteria.com',1,'AQAAAAIAAYagAAAAEPGGhoMeuRNG+Jbsk0UHw+V5xUGd5xwT7Q0aXsUwGj6/bA5Tu1bV2BfsKSB7ChZwtg=='),
(10,10,'Daniela Pinto','daniela.pinto@ferreteria.com',1,'AQAAAAIAAYagAAAAEJeauXnMmoVIbejVlTJfPqsolkxWQL6SXKoDrpj2pgxZScAlVjg4FRkJ6EYMIyIDOA==');

SET FOREIGN_KEY_CHECKS = 1;

DELIMITER $$

DROP TRIGGER IF EXISTS `trg_validar_stock_antes_venta`$$
CREATE TRIGGER `trg_validar_stock_antes_venta`
BEFORE INSERT ON `detalleventa`
FOR EACH ROW
BEGIN
    DECLARE v_stock_actual INT;

    SELECT `StockActual`
    INTO v_stock_actual
    FROM `productos`
    WHERE `CodigoProducto` = NEW.`id_Producto`;

    IF v_stock_actual IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: El producto especificado no existe.';
    ELSEIF v_stock_actual < NEW.`Cantidad` THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error: Stock insuficiente para realizar la venta.';
    END IF;
END$$

DROP TRIGGER IF EXISTS `trg_descontar_stock_despues_venta`$$
CREATE TRIGGER `trg_descontar_stock_despues_venta`
AFTER INSERT ON `detalleventa`
FOR EACH ROW
BEGIN
    UPDATE `productos`
    SET `StockActual` = `StockActual` - NEW.`Cantidad`
    WHERE `CodigoProducto` = NEW.`id_Producto`;
END$$

DROP TRIGGER IF EXISTS `trg_restaurar_stock_eliminar_detalle`$$
CREATE TRIGGER `trg_restaurar_stock_eliminar_detalle`
AFTER DELETE ON `detalleventa`
FOR EACH ROW
BEGIN
    UPDATE `productos`
    SET `StockActual` = `StockActual` + OLD.`Cantidad`
    WHERE `CodigoProducto` = OLD.`id_Producto`;
END$$

DROP PROCEDURE IF EXISTS `sp_RegistrarVentaCompleta`$$
CREATE PROCEDURE `sp_RegistrarVentaCompleta`(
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
        INSERT INTO `venta` (`Fecha`, `id_Cliente`, `id_Empleado`, `id_Caja`)
        VALUES (v_Ahora, p_id_Cliente, p_id_Empleado, p_id_Caja);

        SET v_id_Venta = LAST_INSERT_ID();

        INSERT INTO `detalleventa` (`id_Venta`, `id_Producto`, `Cantidad`, `Precio_Unitario`)
        VALUES (v_id_Venta, p_id_Producto, p_Cantidad, p_Precio_Unitario);

        INSERT INTO `pago` (`Monto`, `MetodoPago`, `Fecha`, `id_Venta`)
        VALUES (p_Monto_Pago, p_MetodoPago, v_Ahora, v_id_Venta);
    COMMIT;
END$$

DROP PROCEDURE IF EXISTS `sp_ProductosReposicion`$$
CREATE PROCEDURE `sp_ProductosReposicion`()
BEGIN
    SELECT
        p.`CodigoProducto`,
        p.`Nombre_Producto`,
        c.`Nombre_categoria` AS `Categoria`,
        p.`StockActual`,
        p.`StockMinimo`,
        (p.`StockMinimo` - p.`StockActual`) AS `Faltante`
    FROM `productos` p
    LEFT JOIN `categoria` c ON p.`id_Categoria` = c.`id_Categoria`
    WHERE p.`StockActual` <= p.`StockMinimo`
    ORDER BY `Faltante` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_EstadisticaMontosVenta`$$
CREATE PROCEDURE `sp_EstadisticaMontosVenta`()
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
    FROM `detalleventa`;

    SET v_rango = v_maximo - v_minimo;

    IF v_total_detalles > 1 THEN
        SELECT
            COALESCE(SUM(POW((`Cantidad` * `Precio_Unitario`) - v_media, 2)) / (v_total_detalles - 1), 0)
        INTO v_varianza
        FROM `detalleventa`;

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

DROP PROCEDURE IF EXISTS `sp_FrecuenciaCategorias`$$
CREATE PROCEDURE `sp_FrecuenciaCategorias`()
BEGIN
    SELECT
        COALESCE(c.`Nombre_categoria`, 'Sin categoría') AS `Categoria`,
        COUNT(dv.`id_DetalleVenta`) AS `fi`,
        CASE
            WHEN (SELECT COUNT(*) FROM `detalleventa`) = 0 THEN 0
            ELSE ROUND(COUNT(dv.`id_DetalleVenta`) / (SELECT COUNT(*) FROM `detalleventa`), 4)
        END AS `hi`,
        CASE
            WHEN (SELECT COUNT(*) FROM `detalleventa`) = 0 THEN 0
            ELSE ROUND((COUNT(dv.`id_DetalleVenta`) / (SELECT COUNT(*) FROM `detalleventa`)) * 100, 2)
        END AS `Porcentaje`
    FROM `detalleventa` dv
    INNER JOIN `productos` p ON dv.`id_Producto` = p.`CodigoProducto`
    LEFT JOIN `categoria` c ON p.`id_Categoria` = c.`id_Categoria`
    GROUP BY c.`id_Categoria`, c.`Nombre_categoria`
    ORDER BY `fi` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_FrecuenciaPagos`$$
CREATE PROCEDURE `sp_Est_FrecuenciaPagos`()
BEGIN
    SELECT
        `MetodoPago`,
        COUNT(*) AS `fi`,
        CASE
            WHEN (SELECT COUNT(*) FROM `pago`) = 0 THEN 0
            ELSE ROUND(COUNT(*) / (SELECT COUNT(*) FROM `pago`), 4)
        END AS `hi`,
        CASE
            WHEN (SELECT COUNT(*) FROM `pago`) = 0 THEN 0
            ELSE ROUND((COUNT(*) / (SELECT COUNT(*) FROM `pago`)) * 100, 2)
        END AS `Porcentaje`,
        COALESCE(SUM(`Monto`), 0) AS `TotalBs`,
        COALESCE(AVG(`Monto`), 0) AS `PromedioBs`
    FROM `pago`
    GROUP BY `MetodoPago`
    ORDER BY `fi` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_RecaudacionDiaria`$$
CREATE PROCEDURE `sp_Est_RecaudacionDiaria`()
BEGIN
    SELECT
        DATE(`Fecha`) AS `Dia`,
        SUM(`Monto`) AS `RecaudacionDia`
    FROM `pago`
    GROUP BY DATE(`Fecha`)
    ORDER BY `Dia` ASC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_DemandaPorHora`$$
CREATE PROCEDURE `sp_Est_DemandaPorHora`()
BEGIN
    SELECT
        HOUR(v.`Fecha`) AS `Hora`,
        COUNT(DISTINCT v.`id_Venta`) AS `TotalVentasHora`
    FROM `venta` v
    GROUP BY HOUR(v.`Fecha`)
    ORDER BY `Hora` ASC;
END$$

DELIMITER ;