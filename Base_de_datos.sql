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

-- 1. Rol (10 registros)
INSERT INTO `Rol` (`Nombre_Rol`) VALUES
('Administrador'),
('Cajero'),
('Vendedor'),
('Almacenero'),
('Supervisor'),
('Contador'),
('Recepcionista'),
('Asistente de Ventas'),
('Encargado de Compras'),
('Auditor');

-- 2. Categoria (10 registros)
INSERT INTO `Categoria` (`Nombre_categoria`) VALUES
('Herramientas Manuales'),
('Herramientas Eléctricas'),
('Ferretería General'),
('Material de Construcción'),
('Pinturas y Acabados'),
('Plomería y Tuberías'),
('Electricidad e Iluminación'),
('Seguridad Industrial'),
('Cerrajería'),
('Adhesivos y Selladores');

-- 3. Proveedor (10 registros)
INSERT INTO `Proveedor` (`Nombre`, `Telefono`, `Ubicacion`) VALUES
('Distribuidora Andina', '22458910', 'Av. Montes 450, La Paz'),
('FerreImport S.R.L.', '22319044', 'Calle Tumusla 712, La Paz'),
('Aceros del Sur', '22784512', 'Av. Kollasuyo 120, La Paz'),
('Pinturas Illimani', '22491023', 'Zona Miraflores, Calle Cuba 88'),
('ElectroBol', '22883411', 'Av. Mariscal Santa Cruz 305'),
('HidroTek Bolivia', '22651290', 'Av. Busch 910, La Paz'),
('Seguridad Total', '22547819', 'Calle Figueroa 234, La Paz'),
('Fijaciones y Pernos', '22901234', 'Av. Buenos Aires 640'),
('Químicos Industriales', '22376541', 'Zona Sopocachi, Calle Sánchez Lima'),
('Suministros Central', '22411876', 'Av. 6 de Agosto 512');

-- 4. Cliente (10 registros)
INSERT INTO `Cliente` (`Nombre`, `Telefono`, `Direccion`) VALUES
('Juan Pérez Mamani', '71234561', 'Zona Sopocachi, Calle 20 de Octubre'),
('María Quispe Condori', '72345672', 'Villa Fátima, Av. Las Américas'),
('Carlos Mendoza Flores', '73456783', 'Miraflores, Calle Capitán Ravelo'),
('Ana Choquehuanca', '74567894', 'Obrajes, Calle 14'),
('Luis Gutiérrez Vargas', '75678905', 'San Pedro, Plaza Sucre'),
('Sofía Apaza Rocha', '76789016', 'Achumani, Calle 25'),
('Diego Huanca Ticona', '77890127', 'El Alto, Av. Juan Pablo II'),
('Valeria Callisaya Paz', '78901238', 'Calacoto, Calle 18'),
('Marco Torrez Nina', '79012349', 'Centro, Calle Comercio'),
('Lucía Mamani Ramos', '70123450', 'Alto Següencoma, Calle 5');

-- 5. Empleado (10 registros)
INSERT INTO `Empleado` (`Nombre`, `Cargo`, `Telefono`, `id_Rol`) VALUES
('Rodrigo Silva', 'Administrador General', '71112233', 1),
('Paola Limachi', 'Cajera Principal', '72223344', 2),
('Kevin Aliaga', 'Vendedor de Mostrador', '73334455', 3),
('Natalia Churata', 'Encargada de Almacén', '74445566', 4),
('Gabriel Paco', 'Supervisor de Turno', '75556677', 5),
('Camila Yanarico', 'Auxiliar Contable', '76667788', 6),
('Brayan Cuentas', 'Vendedor Técnico', '77778899', 3),
('Andrea Machaca', 'Cajera de Apoyo', '78889900', 2),
('Óscar Mamani', 'Almacenero', '79990011', 4),
('Verónica Quisbert', 'Vendedora', '70001122', 3);

-- 6. Caja (10 registros)
INSERT INTO `Caja` (`Fecha_Apertura`, `Monto_Inicial`, `Monto_Final`, `id_Empleado`) VALUES
('2026-11-20 08:30:00.000000', 500.00, 1420.50, 2),
('2026-11-21 08:30:00.000000', 500.00, 1680.00, 2),
('2026-11-22 08:45:00.000000', 500.00, 1290.00, 8),
('2026-11-23 08:30:00.000000', 500.00, 1850.75, 2),
('2026-11-24 08:30:00.000000', 500.00, 1510.20, 8),
('2026-11-25 08:30:00.000000', 500.00, 1940.00, 2),
('2026-11-26 08:30:00.000000', 500.00, 1375.40, 8),
('2026-11-27 08:30:00.000000', 500.00, 2100.00, 2),
('2026-11-28 08:40:00.000000', 500.00, 1620.80, 8),
('2026-11-29 08:30:00.000000', 500.00, 1790.00, 2);

-- 7. Productos (10 registros)
INSERT INTO `Productos` (`CodigoProducto`, `Nombre_Producto`, `PrecioVenta`, `StockMinimo`, `StockActual`, `id_Categoria`, `id_Proveedor`) VALUES
('PRD-001', 'Martillo de Uña 16oz', 45.00, 10, 40, 1, 1),
('PRD-002', 'Taladro Percutor 650W', 380.00, 5, 15, 2, 2),
('PRD-003', 'Caja de Clavos 2.5" (1kg)', 22.00, 20, 80, 3, 8),
('PRD-004', 'Bolsa de Cemento IP-40 (50kg)', 58.00, 30, 120, 4, 3),
('PRD-005', 'Pintura Látex Blanco Galón', 115.00, 8, 35, 5, 4),
('PRD-006', 'Tubería PVC 1/2" (3m)', 28.00, 15, 60, 6, 6),
('PRD-007', 'Interruptor Simple Empotrar', 18.50, 25, 90, 7, 5),
('PRD-008', 'Casco de Seguridad Amarillo', 52.00, 6, 25, 8, 7),
('PRD-009', 'Candado de Bronce 50mm', 65.00, 8, 30, 9, 1),
('PRD-010', 'Silicona Transparente 300ml', 26.00, 12, 55, 10, 9);

-- 8. Venta (10 registros)
INSERT INTO `Venta` (`Fecha`, `id_Cliente`, `id_Empleado`, `id_Caja`) VALUES
('2026-11-20 10:15:00.000000', 1, 3, 1),
('2026-11-21 11:20:00.000000', 2, 7, 2),
('2026-11-22 09:50:00.000000', 3, 3, 3),
('2026-11-23 15:10:00.000000', 4, 10, 4),
('2026-11-24 16:40:00.000000', 5, 7, 5),
('2026-11-25 10:05:00.000000', 6, 3, 6),
('2026-11-26 14:25:00.000000', 7, 10, 7),
('2026-11-27 17:00:00.000000', 8, 3, 8),
('2026-11-28 11:45:00.000000', 9, 7, 9),
('2026-11-29 12:30:00.000000', 10, 10, 10);

-- 9. DetalleVenta (10 registros)
INSERT INTO `DetalleVenta` (`id_Venta`, `id_Producto`, `Cantidad`, `Precio_Unitario`) VALUES
(1, 'PRD-001', 2, 45.00),
(1, 'PRD-003', 1, 22.00),
(2, 'PRD-002', 1, 380.00),
(3, 'PRD-004', 2, 58.00),
(3, 'PRD-010', 1, 26.00),
(4, 'PRD-004', 5, 58.00),
(5, 'PRD-005', 1, 115.00),
(6, 'PRD-005', 2, 115.00),
(7, 'PRD-008', 2, 52.00),
(8, 'PRD-002', 1, 380.00);

-- 10. Pago (10 registros)
INSERT INTO `Pago` (`Monto`, `MetodoPago`, `Fecha`, `id_Venta`) VALUES
(112.00, 'QR', '2026-11-20 10:16:00.000000', 1),
(380.00, 'Efectivo', '2026-11-21 11:21:00.000000', 2),
(142.00, 'Efectivo', '2026-11-22 09:51:00.000000', 3),
(290.00, 'QR', '2026-11-23 15:11:00.000000', 4),
(115.00, 'Efectivo', '2026-11-24 16:41:00.000000', 5),
(230.00, 'QR', '2026-11-25 10:06:00.000000', 6),
(104.00, 'Efectivo', '2026-11-26 14:26:00.000000', 7),
(380.00, 'QR', '2026-11-27 17:01:00.000000', 8),
(137.00, 'Efectivo', '2026-11-28 11:46:00.000000', 9),
(176.00, 'QR', '2026-11-29 12:31:00.000000', 10);

COMMIT;



