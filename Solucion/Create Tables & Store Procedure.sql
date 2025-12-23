USE [GD1C2025]
GO

CREATE SCHEMA [NULLIX]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [NULLIX].[Modelo_Sillon] (
    [codigo_modelo_sillon] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [modelo] [nvarchar](255) NOT NULL,
    [descripcion] [nvarchar](255) NOT NULL,
    [precioBase_modelo] [decimal](18,2) NOT NULL
);
GO

CREATE TABLE [NULLIX].[Medida_Sillon] (
    [codigo_medida] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [alto] [decimal](18,2) NOT NULL,
    [ancho] [decimal](18,2) NOT NULL,
    [profundidad] [decimal](18,2) NOT NULL,
    [precioBase_medida] [decimal](18,2) NOT NULL
);
GO

CREATE TABLE [NULLIX].[Material] (
    [codigo_material] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [tipo_material] [nvarchar](255) NOT NULL,
    [material_nombre] [nvarchar](255) NOT NULL,
    [material_descripcion] [nvarchar](255) NOT NULL,
    [precio] [decimal](38,2) NOT NULL
);
GO

CREATE TABLE [NULLIX].[Estado] (
    [cod_estado] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [descripcion] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[Provincia] (
    [cod_prov] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [nom_provincia] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[Localidad] (
    [cod_localidad] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [nom_localidad] [nvarchar](255) NOT NULL,
    [cod_prov] [bigint] NOT NULL,
    FOREIGN KEY ([cod_prov]) REFERENCES [NULLIX].[Provincia]([cod_prov])
);
GO

CREATE TABLE [NULLIX].[Sillon] (
    [codigo_sillon] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [codigo_modelo_sillon] [bigint] NOT NULL,
    [codigo_medida] [bigint] NOT NULL,
    [precio_sillon] [decimal](18,2) NOT NULL,
    FOREIGN KEY ([codigo_modelo_sillon]) REFERENCES [NULLIX].[Modelo_Sillon]([codigo_modelo_sillon]) , 
    FOREIGN KEY ([codigo_medida]) REFERENCES [NULLIX].[Medida_Sillon]([codigo_medida])
);
GO

CREATE TABLE [NULLIX].[Madera] (
    [codigo_material] [bigint] NOT NULL,
    [madera_color] [nvarchar](255) NOT NULL,
    [madera_dureza] [nvarchar](255) NOT NULL,
    PRIMARY KEY ([codigo_material]),
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[Material]([codigo_material])
);
GO

CREATE TABLE [NULLIX].[Tela] (
    [codigo_material] [bigint] NOT NULL,
    [tela_color] [nvarchar](255) NOT NULL,
    [tela_textura] [nvarchar](255) NOT NULL,
    PRIMARY KEY ([codigo_material]),
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[Material]([codigo_material])
);
GO

CREATE TABLE [NULLIX].[Relleno] (
    [codigo_material] [bigint] NOT NULL,
    [relleno_densidad] [decimal](38,2) NOT NULL,
    PRIMARY KEY ([codigo_material]),
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[Material]([codigo_material])
);
GO

CREATE TABLE [NULLIX].[Material_Por_Sillon] (
    [codigo_material] [bigint] NOT NULL,
    [codigo_sillon] [bigint] NOT NULL,
    [material_precio] [decimal](38,2) NOT NULL,
    PRIMARY KEY ([codigo_material], [codigo_sillon]),
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[Material]([codigo_material]),
    FOREIGN KEY ([codigo_sillon]) REFERENCES [NULLIX].[Sillon]([codigo_sillon])
);
GO

CREATE TABLE [NULLIX].[Cliente] (
    [nro_cliente] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [dni] [bigint] NOT NULL,
    [nombre] [nvarchar](255) NOT NULL,
    [apellido] [nvarchar](255) NOT NULL,
    [fechaNacimiento] [datetime2](6) NOT NULL,
    [mail] [nvarchar](255) NOT NULL,
    [direccion] [nvarchar](255) NOT NULL,
    [telefono] [nvarchar](255) NOT NULL,
    [cod_localidad] [bigint] NOT NULL,
    FOREIGN KEY ([cod_localidad]) REFERENCES [NULLIX].[Localidad]([cod_localidad])
);
GO

CREATE TABLE [NULLIX].[Sucursal] (
    [nro_sucursal] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [cod_localidad] [bigint] NOT NULL,
    [direccion] [nvarchar](255),
    [telefono] [nvarchar](255),
    [mail] [nvarchar](255),
    FOREIGN KEY ([cod_localidad]) REFERENCES [NULLIX].[Localidad]([cod_localidad])
);
GO

CREATE TABLE [NULLIX].[Proveedor] (
    [nro_proveedor] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [cod_localidad] [bigint] NOT NULL,
    [razon_social] [nvarchar](255) NOT NULL,
    [cuit] [nvarchar](255) NOT NULL,
    [direccion] [nvarchar](255) NOT NULL,
    [telefono] [nvarchar](255) NOT NULL,
    [mail] [nvarchar](255) NOT NULL,
    FOREIGN KEY ([cod_localidad]) REFERENCES [NULLIX].[Localidad]([cod_localidad])
);
GO

CREATE TABLE [NULLIX].[Pedido] (
    [nro_pedido] [decimal](18, 0) NOT NULL PRIMARY KEY,
    [fecha_hora_pedido] [datetime2](6) NOT NULL,
    [total_pedido] [decimal](18, 2) NOT NULL,
    [cod_estado] [bigint] NOT NULL,
    [nro_sucursal] [bigint] NOT NULL,
    [nro_cliente] [bigint] NOT NULL,
    FOREIGN KEY ([cod_estado]) REFERENCES [NULLIX].[Estado]([cod_estado]),
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_cliente]) REFERENCES [NULLIX].[Cliente]([nro_cliente])
);
GO

CREATE TABLE [NULLIX].[Factura] (
    [nro_factura] [bigint] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [factura_fecha] [datetime2](6) NOT NULL,
    [factura_total] [decimal](38,2) NOT NULL,
    [nro_sucursal] [bigint] NOT NULL,
    [nro_cliente] [bigint] NOT NULL,
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_cliente]) REFERENCES [NULLIX].[Cliente]([nro_cliente])
);
GO

CREATE TABLE [NULLIX].[Compra] (
    [nro_compra] [decimal](18,0) NOT NULL PRIMARY KEY,
    [fecha_compra] [datetime2](6) NOT NULL,
    [total_compra] [decimal](18,2) NOT NULL,
    [nro_sucursal] [bigint] NOT NULL,
    [nro_proveedor] [bigint] NOT NULL,
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_proveedor]) REFERENCES [NULLIX].[Proveedor]([nro_proveedor]) 
);
GO

CREATE TABLE [NULLIX].[Sillon_Por_Pedido] (
    [codigo_sillon] [bigint] NOT NULL,
    [nro_pedido] [decimal](18, 0) NOT NULL,
    [cantidad] [bigint] NOT NULL,
    [precio_sillon] [decimal](18, 2) NOT NULL,
    [subtotal] [decimal](18, 2),
    PRIMARY KEY ([codigo_sillon], [nro_pedido]),
    FOREIGN KEY ([codigo_sillon]) REFERENCES [NULLIX].[Sillon]([codigo_sillon]),
    FOREIGN KEY ([nro_pedido]) REFERENCES [NULLIX].[Pedido]([nro_pedido])
);
GO

CREATE TABLE [NULLIX].[Pedido_Cancelado] (
    [nro_pedido_cancelado] [bigint] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [pedido_cancelacion_fecha] [datetime2](6) NOT NULL,
    [pedido_cancelacion_motivo] [varchar](255) NOT NULL,
    [nro_pedido] [decimal](18, 0) NOT NULL,
    FOREIGN KEY ([nro_pedido]) REFERENCES [NULLIX].[Pedido]([nro_pedido])
);
GO

CREATE TABLE [NULLIX].[Envio] (
    [nro_envio] [decimal](18) NOT NULL PRIMARY KEY,
    [fecha_programada] [datetime2](6) NOT NULL,
    [fecha_entrega] [datetime2](6),
    [importe_traslado] [decimal](18,2),
    [importe_subida] [decimal](18,2),
    [envio_total] [decimal](18,2),
    [nro_factura] [bigint] NOT NULL,
    FOREIGN KEY ([nro_factura]) REFERENCES [NULLIX].[Factura]([nro_factura])
);
GO

CREATE TABLE [NULLIX].[Detalle_Factura] (
    [precio] [decimal](18,2) NOT NULL,
    [cantidad] [decimal](18) NOT NULL,
    [subtotal] [decimal](18,2) NOT NULL,
    [codigo_sillon] [bigint] NOT NULL,
    [nro_pedido] [decimal](18) NOT NULL,
    [nro_factura] [bigint] NOT NULL,
    PRIMARY KEY ([codigo_sillon], [nro_pedido], [nro_factura]),
    FOREIGN KEY ([codigo_sillon], [nro_pedido]) REFERENCES [NULLIX].[Sillon_Por_Pedido]([codigo_sillon], [nro_pedido]),
    FOREIGN KEY ([nro_factura]) REFERENCES [NULLIX].[Factura]([nro_factura])
);
GO

CREATE TABLE [NULLIX].[Detalle_Compra] (
    [nro_detalle_compra] [bigint] IDENTITY(1,1) PRIMARY KEY,
    [cantidad] [decimal](18,0) NOT NULL,
    [subtotal] [decimal](18,2) NOT NULL,
    [precio_detalle_compra] [decimal](18,2) NOT NULL,
    [codigo_material] [bigint] NOT NULL,
    [nro_compra] [decimal](18, 0) NOT NULL,
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[Material]([codigo_material]),
    FOREIGN KEY ([nro_compra]) REFERENCES [NULLIX].[Compra]([nro_compra])
);
GO















































------------------------------------------------------------------
CREATE PROCEDURE NULLIX.InsertarDatosDesdeMaestra
AS
BEGIN
    SET NOCOUNT ON;

    -- Provincia
    INSERT INTO NULLIX.Provincia(nom_provincia)
    SELECT DISTINCT [provincia]
    FROM (
        SELECT [Sucursal_Provincia] AS provincia FROM [gd_esquema].[Maestra]
        UNION
        SELECT [Cliente_Provincia] FROM [gd_esquema].[Maestra]
        UNION
        SELECT [Proveedor_Provincia] FROM [gd_esquema].[Maestra]
    ) AS unidas
    WHERE provincia IS NOT NULL;

    -- Localidad
    INSERT INTO NULLIX.Localidad (nom_localidad, cod_prov)
    SELECT DISTINCT [localidad], cod_prov
    FROM (
        SELECT Sucursal_Localidad as localidad, p.cod_prov
        FROM gd_esquema.Maestra m 
        JOIN NULLIX.Provincia p ON m.Sucursal_Provincia = p.nom_provincia
        UNION
        SELECT Cliente_Localidad, p.cod_prov
        FROM gd_esquema.Maestra m 
        JOIN NULLIX.Provincia p ON m.Cliente_Provincia = p.nom_provincia
        UNION
        SELECT Proveedor_Localidad, p.cod_prov
        FROM gd_esquema.Maestra m 
        JOIN NULLIX.Provincia p ON m.Proveedor_Provincia = p.nom_provincia
    ) AS unidas
    WHERE localidad IS NOT NULL;

    -- Sucursal
    SET IDENTITY_INSERT NULLIX.Sucursal ON;
    INSERT INTO NULLIX.Sucursal (nro_sucursal, cod_localidad, direccion, telefono, mail)
    SELECT DISTINCT Sucursal_NroSucursal, l.cod_localidad, m.Sucursal_Direccion, m.Sucursal_telefono, m.Sucursal_mail 
    FROM gd_esquema.Maestra m 
    JOIN NULLIX.Localidad l ON l.nom_localidad = m.Sucursal_Localidad
    JOIN NULLIX.Provincia p ON l.cod_prov = p.cod_prov AND m.Sucursal_Provincia = p.nom_provincia;
    SET IDENTITY_INSERT NULLIX.Sucursal OFF;

    -- Cliente
    INSERT INTO NULLIX.Cliente (dni, nombre, apellido, fechaNacimiento, mail, direccion, telefono, cod_localidad)
    SELECT DISTINCT m.Cliente_Dni, m.Cliente_Nombre, m.Cliente_Apellido, m.Cliente_FechaNacimiento, m.Cliente_Mail, m.Cliente_Direccion, m.Cliente_Telefono, l.cod_localidad
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Localidad l ON l.nom_localidad = m.Cliente_Localidad
    JOIN NULLIX.Provincia p ON l.cod_prov = p.cod_prov AND m.Cliente_Provincia = p.nom_provincia;

    -- Proveedor
    INSERT INTO NULLIX.Proveedor(cod_localidad, razon_social, cuit, direccion, telefono, mail)
    SELECT DISTINCT l.cod_localidad, m.Proveedor_RazonSocial, m.Proveedor_Cuit, m.Proveedor_Direccion, m.Proveedor_Telefono, m.Proveedor_Mail
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Localidad l ON l.nom_localidad = m.Proveedor_Localidad
    JOIN NULLIX.Provincia p ON l.cod_prov = p.cod_prov AND m.Proveedor_Provincia = p.nom_provincia;

    -- Modelo Sillon
    SET IDENTITY_INSERT NULLIX.Modelo_Sillon ON;
    INSERT INTO NULLIX.Modelo_Sillon (codigo_modelo_sillon, modelo, descripcion, precioBase_modelo)
    SELECT DISTINCT m.Sillon_Modelo_Codigo, m.Sillon_Modelo, m.Sillon_Modelo_Descripcion, m.Sillon_Modelo_Precio
    FROM gd_esquema.Maestra m
    WHERE m.Sillon_Modelo_Codigo IS NOT NULL;
    SET IDENTITY_INSERT NULLIX.Modelo_Sillon OFF;

    -- Medida Sillon
    INSERT INTO NULLIX.Medida_Sillon (alto, ancho, profundidad, precioBase_medida)
    SELECT DISTINCT m.Sillon_Medida_Alto, m.Sillon_Medida_Ancho, m.Sillon_Medida_Profundidad, m.Sillon_Medida_Precio
    FROM gd_esquema.Maestra m
    WHERE m.Sillon_Medida_Alto IS NOT NULL;

    -- Material
    INSERT INTO NULLIX.Material (tipo_material, material_nombre, material_descripcion, precio)
    SELECT DISTINCT m.Material_Tipo, m.Material_Nombre, m.Material_Descripcion, m.Material_Precio
    FROM gd_esquema.Maestra m
    WHERE m.Material_Tipo IS NOT NULL AND m.Material_Nombre IS NOT NULL AND m.Material_Descripcion IS NOT NULL AND m.Material_Precio IS NOT NULL;

    -- Tela
    INSERT INTO NULLIX.Tela (codigo_material, tela_color, tela_textura)
    SELECT DISTINCT ma.codigo_material, m.Tela_Color, m.Tela_Textura
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Material ma ON ma.tipo_material = m.Material_Tipo AND ma.material_nombre = m.Material_Nombre AND ma.material_descripcion = m.Material_Descripcion AND ma.precio = m.Material_Precio
    WHERE m.Tela_Color IS NOT NULL AND m.Tela_Textura IS NOT NULL;

    -- Madera
    INSERT INTO NULLIX.Madera (codigo_material, madera_color, madera_dureza)
    SELECT DISTINCT ma.codigo_material, m.Madera_Color, m.Madera_Dureza
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Material ma ON ma.tipo_material = m.Material_Tipo AND ma.material_nombre = m.Material_Nombre AND ma.material_descripcion = m.Material_Descripcion AND ma.precio = m.Material_Precio
    WHERE m.Madera_Color IS NOT NULL AND m.Madera_Dureza IS NOT NULL;

    -- Relleno
    INSERT INTO NULLIX.Relleno(codigo_material, relleno_densidad)
    SELECT DISTINCT ma.codigo_material, m.Relleno_Densidad
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Material ma ON ma.tipo_material = m.Material_Tipo AND ma.material_nombre = m.Material_Nombre AND ma.material_descripcion = m.Material_Descripcion AND ma.precio = m.Material_Precio
    WHERE m.Relleno_Densidad IS NOT NULL;

    -- Sillon
    SET IDENTITY_INSERT NULLIX.Sillon ON;
    INSERT INTO NULLIX.Sillon (codigo_sillon, codigo_modelo_sillon, codigo_medida, precio_sillon)
    SELECT DISTINCT m.Sillon_Codigo, mo.codigo_modelo_sillon, me.codigo_medida,
        m.Sillon_Modelo_Precio + m.Sillon_Medida_Precio + ISNULL(pm.total_materiales, 0) AS precio_total
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Modelo_Sillon mo ON m.Sillon_Modelo_Codigo = mo.codigo_modelo_sillon
    JOIN NULLIX.Medida_Sillon me ON m.Sillon_Medida_Alto = me.alto AND m.Sillon_Medida_Ancho = me.ancho AND m.Sillon_Medida_Profundidad = me.profundidad
    JOIN (
        SELECT m.Sillon_Codigo, SUM(m.Material_Precio) AS total_materiales
        FROM gd_esquema.Maestra m
        WHERE m.Sillon_Codigo IS NOT NULL
        GROUP BY m.Sillon_Codigo
    ) pm ON m.Sillon_Codigo = pm.Sillon_Codigo
    WHERE m.Sillon_Codigo IS NOT NULL;
    SET IDENTITY_INSERT NULLIX.Sillon OFF;

    -- Material Por Sillon
    INSERT INTO NULLIX.Material_Por_Sillon (codigo_material, codigo_sillon, material_precio)
    SELECT DISTINCT ma.codigo_material, m.Sillon_Codigo, m.Material_Precio
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Material ma ON ma.tipo_material = m.Material_Tipo AND ma.material_nombre = m.Material_Nombre AND ma.material_descripcion = m.Material_Descripcion AND ma.precio = m.Material_Precio
    WHERE m.Sillon_Codigo IS NOT NULL AND m.Material_Nombre IS NOT NULL;

    -- Estado
    INSERT INTO NULLIX.Estado(descripcion)
    SELECT DISTINCT Pedido_Estado FROM gd_esquema.Maestra WHERE Pedido_Estado IS NOT NULL;

    -- Pedido
    INSERT INTO NULLIX.Pedido (nro_pedido, fecha_hora_pedido, total_pedido, cod_estado, nro_sucursal, nro_cliente)
    SELECT DISTINCT m.Pedido_Numero, m.Pedido_Fecha, m.Pedido_Total, e.cod_estado, m.Sucursal_NroSucursal, c.nro_cliente
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Estado e ON m.Pedido_Estado = e.descripcion
    JOIN NULLIX.Sucursal s ON m.Sucursal_NroSucursal = s.nro_sucursal
    JOIN NULLIX.Cliente c ON m.Cliente_Dni = c.dni;

    -- Sillon por Pedido
    INSERT INTO NULLIX.Sillon_Por_Pedido (nro_pedido, codigo_sillon, cantidad, precio_sillon, subtotal)
    SELECT DISTINCT m.Pedido_Numero, m.Sillon_Codigo, m.Detalle_Pedido_Cantidad, m.Detalle_Pedido_Precio, m.Detalle_Pedido_SubTotal
    FROM gd_esquema.Maestra m
    WHERE m.Pedido_Numero IS NOT NULL AND m.Sillon_Codigo IS NOT NULL;

    -- Factura
    SET IDENTITY_INSERT NULLIX.Factura ON;
    INSERT INTO NULLIX.Factura (nro_factura, factura_fecha, factura_total, nro_sucursal, nro_cliente)
    SELECT DISTINCT m.Factura_Numero, m.Factura_Fecha, m.Factura_Total, s.nro_sucursal, c.nro_cliente
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Sucursal s ON m.Sucursal_NroSucursal = s.nro_sucursal
    JOIN NULLIX.Cliente c ON m.Cliente_Dni = c.dni
    WHERE m.Factura_Numero IS NOT NULL AND c.nro_cliente IS NOT NULL;
    SET IDENTITY_INSERT NULLIX.Factura OFF;

    -- Compra
    INSERT INTO NULLIX.Compra (nro_compra, fecha_compra, total_compra, nro_sucursal, nro_proveedor)
    SELECT DISTINCT m.Compra_Numero, m.Compra_Fecha, m.Compra_Total, s.nro_sucursal, p.nro_proveedor
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Proveedor p ON m.Proveedor_Cuit = p.cuit
    JOIN NULLIX.Sucursal s ON m.Sucursal_NroSucursal = s.nro_sucursal
    WHERE m.Compra_Numero IS NOT NULL;

    -- Envio
    INSERT INTO NULLIX.Envio (nro_envio, fecha_programada, fecha_entrega, importe_traslado, importe_subida, envio_total, nro_factura)
    SELECT DISTINCT m.Envio_Numero, m.Envio_Fecha_Programada, m.Envio_Fecha, m.Envio_ImporteTraslado, m.Envio_importeSubida, m.Envio_Total, f.nro_factura
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Factura f ON f.nro_factura = m.Factura_Numero
    WHERE m.Envio_Numero IS NOT NULL;

    -- Pedido Cancelado
    INSERT INTO NULLIX.Pedido_Cancelado (pedido_cancelacion_fecha, pedido_cancelacion_motivo, nro_pedido)
    SELECT DISTINCT m.Pedido_Cancelacion_Fecha, m.Pedido_Cancelacion_Motivo, p.nro_pedido
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Pedido p ON p.nro_pedido = m.Pedido_Numero
    WHERE m.Pedido_Cancelacion_Fecha IS NOT NULL AND m.Pedido_Cancelacion_Motivo IS NOT NULL;

    -- Detalle Factura
    INSERT INTO NULLIX.Detalle_Factura (nro_factura, nro_pedido, codigo_sillon, precio, cantidad, subtotal)
    SELECT DISTINCT f.nro_factura, m.Pedido_Numero, spp.codigo_sillon, spp.precio_sillon, spp.cantidad, spp.subtotal
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Factura f ON f.nro_factura = m.Factura_Numero
    JOIN NULLIX.Sillon_Por_Pedido spp ON spp.nro_pedido = m.Pedido_Numero
        AND spp.precio_sillon = m.Detalle_Factura_Precio
        AND spp.cantidad = m.Detalle_Factura_Cantidad
        AND spp.subtotal = m.Detalle_Factura_SubTotal
    WHERE m.Pedido_Numero IS NOT NULL AND m.Factura_Numero IS NOT NULL
        AND m.Detalle_Factura_Precio IS NOT NULL
        AND m.Detalle_Factura_Cantidad IS NOT NULL
        AND m.Detalle_Factura_SubTotal IS NOT NULL;

    -- Detalle Compra
    INSERT INTO NULLIX.Detalle_Compra (cantidad, precio_detalle_compra, subtotal, codigo_material, nro_compra)
    SELECT DISTINCT m.Detalle_Compra_Cantidad, m.Detalle_Compra_Precio, m.Detalle_Compra_SubTotal, t.codigo_material, c.nro_compra
    FROM gd_esquema.Maestra m
    JOIN NULLIX.Material t ON t.material_descripcion = m.Material_Descripcion
    JOIN NULLIX.Compra c ON c.nro_compra = m.Compra_Numero;
END


-- EJECUTAR STORED PROCEDURE 

EXEC [NULLIX].[InsertarDatosDesdeMaestra];
