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

USE FerreteriaValdivia;

DELIMITER $$

-- ==========================================
-- TRIGGERS (ÚNICA VEZ)
-- ==========================================

DROP TRIGGER IF EXISTS `trg_validar_stock_antes_venta`$$
CREATE TRIGGER `trg_validar_stock_antes_venta`
BEFORE INSERT ON `DetalleVenta`
FOR EACH ROW
BEGIN
    DECLARE v_stock_actual INT;

    SELECT `StockActual`
    INTO v_stock_actual
    FROM `Productos`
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
AFTER INSERT ON `DetalleVenta`
FOR EACH ROW
BEGIN
    UPDATE `Productos`
    SET `StockActual` = `StockActual` - NEW.`Cantidad`
    WHERE `CodigoProducto` = NEW.`id_Producto`;
END$$

DROP TRIGGER IF EXISTS `trg_restaurar_stock_eliminar_detalle`$$
CREATE TRIGGER `trg_restaurar_stock_eliminar_detalle`
AFTER DELETE ON `DetalleVenta`
FOR EACH ROW
BEGIN
    UPDATE `Productos`
    SET `StockActual` = `StockActual` + OLD.`Cantidad`
    WHERE `CodigoProducto` = OLD.`id_Producto`;
END$$

-- ==========================================
-- PROCEDIMIENTOS ALMACENADOS (ÚNICA VEZ)
-- ==========================================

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
        INSERT INTO `Venta` (`Fecha`, `id_Cliente`, `id_Empleado`, `id_Caja`)
        VALUES (v_Ahora, p_id_Cliente, p_id_Empleado, p_id_Caja);

        SET v_id_Venta = LAST_INSERT_ID();

        INSERT INTO `DetalleVenta` (`id_Venta`, `id_Producto`, `Cantidad`, `Precio_Unitario`)
        VALUES (v_id_Venta, p_id_Producto, p_Cantidad, p_Precio_Unitario);

        INSERT INTO `Pago` (`Monto`, `MetodoPago`, `Fecha`, `id_Venta`)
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
    FROM `Productos` p
    LEFT JOIN `Categoria` c ON p.`id_Categoria` = c.`id_Categoria`
    WHERE p.`StockActual` <= p.`StockMinimo`
    ORDER BY `Faltante` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_EstadisticaMontosVenta`$$
CREATE PROCEDURE `sp_EstadisticaMontosVenta`()
BEGIN
    SELECT
        COUNT(*) AS `TotalDetalles`,
        COALESCE(SUM(`Cantidad` * `Precio_Unitario`), 0) AS `RecaudacionTotal`,
        COALESCE(AVG(`Cantidad` * `Precio_Unitario`), 0) AS `Media`,
        COALESCE(MIN(`Cantidad` * `Precio_Unitario`), 0) AS `Minimo`,
        COALESCE(MAX(`Cantidad` * `Precio_Unitario`), 0) AS `Maximo`,
        COALESCE(MAX(`Cantidad` * `Precio_Unitario`) - MIN(`Cantidad` * `Precio_Unitario`), 0) AS `Rango`,
        COALESCE(VAR_SAMP(`Cantidad` * `Precio_Unitario`), 0) AS `VarianzaMuestral`,
        COALESCE(STDDEV_SAMP(`Cantidad` * `Precio_Unitario`), 0) AS `DesviacionEstandar`,
        CASE
            WHEN COALESCE(AVG(`Cantidad` * `Precio_Unitario`), 0) = 0 THEN 0
            ELSE (COALESCE(STDDEV_SAMP(`Cantidad` * `Precio_Unitario`), 0) / AVG(`Cantidad` * `Precio_Unitario`)) * 100
        END AS `CoeficienteVariacion`
    FROM `DetalleVenta`;
END$$

DROP PROCEDURE IF EXISTS `sp_FrecuenciaCategorias`$$
CREATE PROCEDURE `sp_FrecuenciaCategorias`()
BEGIN
    DECLARE v_total INT;
    SELECT COUNT(*) INTO v_total FROM `DetalleVenta`;

    SELECT
        COALESCE(c.`Nombre_categoria`, 'Sin categoría') AS `Categoria`,
        COUNT(dv.`id_DetalleVenta`) AS `fi`,
        CASE WHEN v_total = 0 THEN 0 ELSE ROUND(COUNT(dv.`id_DetalleVenta`) / v_total, 4) END AS `hi`,
        CASE WHEN v_total = 0 THEN 0 ELSE ROUND((COUNT(dv.`id_DetalleVenta`) / v_total) * 100, 2) END AS `Porcentaje`
    FROM `DetalleVenta` dv
    INNER JOIN `Productos` p ON dv.`id_Producto` = p.`CodigoProducto`
    LEFT JOIN `Categoria` c ON p.`id_Categoria` = c.`id_Categoria`
    GROUP BY c.`id_Categoria`, c.`Nombre_categoria`
    ORDER BY `fi` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_FrecuenciaPagos`$$
CREATE PROCEDURE `sp_Est_FrecuenciaPagos`()
BEGIN
    DECLARE v_total INT DEFAULT 0;
    SELECT COUNT(*) INTO v_total FROM `Pago`;

    SELECT
        `MetodoPago`,
        COUNT(*) AS `fi`,
        CASE WHEN v_total = 0 THEN 0 ELSE ROUND(COUNT(*) / v_total, 4) END AS `hi`,
        CASE WHEN v_total = 0 THEN 0 ELSE ROUND((COUNT(*) / v_total) * 100, 2) END AS `Porcentaje`,
        COALESCE(SUM(`Monto`), 0) AS `TotalBs`,
        COALESCE(AVG(`Monto`), 0) AS `PromedioBs`
    FROM `Pago`
    GROUP BY `MetodoPago`
    ORDER BY `fi` DESC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_RecaudacionDiaria`$$
CREATE PROCEDURE `sp_Est_RecaudacionDiaria`()
BEGIN
    SELECT
        DATE(`Fecha`) AS `Dia`,
        SUM(`Monto`) AS `RecaudacionDia`
    FROM `Pago`
    GROUP BY DATE(`Fecha`)
    ORDER BY `Dia` ASC;
END$$

DROP PROCEDURE IF EXISTS `sp_Est_DemandaPorHora`$$
CREATE PROCEDURE `sp_Est_DemandaPorHora`()
BEGIN
    SELECT
        HOUR(v.`Fecha`) AS `Hora`,
        COUNT(DISTINCT v.`id_Venta`) AS `TotalVentasHora`
    FROM `Venta` v
    GROUP BY HOUR(v.`Fecha`)
    ORDER BY `Hora` ASC;
END$$

DELIMITER ;