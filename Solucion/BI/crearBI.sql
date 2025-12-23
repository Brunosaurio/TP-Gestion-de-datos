-- creacion de tablas del modelo BI --
-- modelo estrella/constelacion

 -- DIMENSIONES
USE [GD1C2025];
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [NULLIX].[BI_Dimension_Tiempo] (
    [id_fecha] [bigint] NOT NULL PRIMARY KEY,
    [fecha] [date] NOT NULL,
    [dia] [bigint] NOT NULL,
    [mes] [bigint] NOT NULL,
    [cuatrimestre] [bigint] NOT NULL,
    [anio] [bigint] NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Cliente](
    [nro_cliente] [bigint] NOT NULL PRIMARY KEY,
    [dni] [bigint] NOT NULL,
    [nombre] [nvarchar](255) NOT NULL,
    [apellido] [nvarchar](255) NOT NULL,
    [fechaNacimiento] [nvarchar](6) NOT NULL,
    [mail] [nvarchar](255) NOT NULL,
    [direccion] [nvarchar](255) NOT NULL,
	[telefono] [nvarchar](255) NOT NULL,
    [rango_etario] [nvarchar](255) NOT NULL,
    [nom_localidad] [nvarchar](255) NOT NULL,
    [nom_provincia] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Sucursal] (
    [nro_sucursal] [bigint] NOT NULL PRIMARY KEY,
    [direccion] [nvarchar](255) NOT NULL,
    [telefono] [nvarchar](255) NOT NULL,
    [mail] [nvarchar](255) NOT NULL,
    [nom_localidad] [nvarchar](255) NOT NULL,
    [nom_provincia] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Turno] (
    [id_turno] [bigint] IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [franja_horaria] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Estado] (
    [cod_estado] [bigint] NOT NULL PRIMARY KEY,
    [descripcion] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Sillon] (
    [codigo_sillon] [bigint] NOT NULL PRIMARY KEY,
    [modelo] [nvarchar](255) NOT NULL,
    [descripcion] [nvarchar](255) NOT NULL,
    [alto] [decimal](18,2) NOT NULL,
    [ancho] [decimal](18,2) NOT NULL,
    [profundidad] [decimal](18,2) NOT NULL,
    [relleno_nombre] [nvarchar](255) NOT NULL,
    [relleno_descripcion] [nvarchar](255) NOT NULL,
    [relleno_densidad] [nvarchar](255) NOT NULL,
    [tela_nombre] [nvarchar](255) NOT NULL,
    [tela_descripcion] [nvarchar](255) NOT NULL,
    [tela_color] [nvarchar](255) NOT NULL,
    [tela_textura] [nvarchar](255) NOT NULL,
    [madera_nombre] [nvarchar](255) NOT NULL,
    [madera_descripcion] [nvarchar](255) NOT NULL,
    [madera_color] [nvarchar](255) NOT NULL,
    [madera_dureza] [nvarchar](255) NOT NULL,
    [precioSillon] [decimal](18,2) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Proveedor] (
    [nro_proveedor] [bigint] NOT NULL PRIMARY KEY,
    [razon_social] [nvarchar](255) NOT NULL,
    [cuit] [nvarchar](255) NOT NULL,
    [direccion] [nvarchar](255) NOT NULL,
    [telefono] [nvarchar](255) NOT NULL,
    [mail] [nvarchar](255) NOT NULL,
    [nom_localidad] [nvarchar](255) NOT NULL,
    [nom_provincia] [nvarchar](255) NOT NULL
);
GO

CREATE TABLE [NULLIX].[BI_Dimension_Material] (
    [codigo_material] [bigint] NOT NULL PRIMARY KEY,
    [tipo_material] [nvarchar](255) NOT NULL,
    [material_nombre] [nvarchar](255) NOT NULL,
    [material_descripcion] [nvarchar](255) NOT NULL,
    [precio] [decimal](38,2) NOT NULL
);
GO

-- HECHOS

CREATE TABLE [NULLIX].[BI_Hechos_Pedidos] (
    [nro_sucursal] [bigint] NOT NULL,
    [nro_cliente] [bigint] NOT NULL,
    [id_fecha] [bigint] NOT NULL,
    [codigo_sillon] [bigint] NOT NULL,
    [id_turno] [bigint] NOT NULL,
    [cod_estado] [bigint] NOT NULL,
    [cantidad] [bigint] NOT NULL,
    [total_pedido] [decimal](18,2) NOT NULL,

    PRIMARY KEY ([nro_sucursal], [nro_cliente], [id_fecha], [codigo_sillon], [id_turno], [cod_estado]),
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[BI_Dimension_Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_cliente]) REFERENCES [NULLIX].[BI_Dimension_Cliente]([nro_cliente]),
    FOREIGN KEY ([id_fecha]) REFERENCES [NULLIX].[BI_Dimension_Tiempo]([id_fecha]),
    FOREIGN KEY ([codigo_sillon]) REFERENCES [NULLIX].[BI_Dimension_Sillon]([codigo_sillon]),
    FOREIGN KEY ([id_turno]) REFERENCES [NULLIX].[BI_Dimension_Turno]([id_turno]),
    FOREIGN KEY ([cod_estado]) REFERENCES [NULLIX].[BI_Dimension_Estado]([cod_estado])
);
GO

CREATE TABLE [NULLIX].[BI_Hechos_Facturacion] (
    [nro_sucursal] [bigint] NOT NULL,
    [nro_cliente] [bigint] NOT NULL,
    [id_fecha] [bigint] NOT NULL,
    [codigo_sillon] [bigint] NOT NULL,
    [cantidad] [bigint] NOT NULL,
    [factura_total] [decimal](38,2) NOT NULL,

    PRIMARY KEY ([nro_sucursal], [nro_cliente], [id_fecha], [codigo_sillon]),
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[BI_Dimension_Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_cliente]) REFERENCES [NULLIX].[BI_Dimension_Cliente]([nro_cliente]),
    FOREIGN KEY ([id_fecha]) REFERENCES [NULLIX].[BI_Dimension_Tiempo]([id_fecha]),
    FOREIGN KEY ([codigo_sillon]) REFERENCES [NULLIX].[BI_Dimension_Sillon]([codigo_sillon])
);
GO

CREATE TABLE [NULLIX].[BI_Hechos_Compras] (
    [nro_sucursal] [bigint] NOT NULL,
    [nro_proveedor] [bigint] NOT NULL,
    [id_fecha] [bigint] NOT NULL,
    [codigo_material] [bigint] NOT NULL,
    [cantidad] [bigint] NOT NULL,
    [total_compra] [decimal](18,2) NOT NULL,

    PRIMARY KEY ([nro_sucursal], [nro_proveedor], [id_fecha], [codigo_material]),
    FOREIGN KEY ([nro_sucursal]) REFERENCES [NULLIX].[BI_Dimension_Sucursal]([nro_sucursal]),
    FOREIGN KEY ([nro_proveedor]) REFERENCES [NULLIX].[BI_Dimension_Proveedor]([nro_proveedor]),
    FOREIGN KEY ([id_fecha]) REFERENCES [NULLIX].[BI_Dimension_Tiempo]([id_fecha]),
    FOREIGN KEY ([codigo_material]) REFERENCES [NULLIX].[BI_Dimension_Material]([codigo_material])
);
GO

CREATE TABLE [NULLIX].[BI_Hechos_Envios] (
    [id_fecha] [bigint] NOT NULL,
    [nro_cliente] [bigint] NOT NULL,
    [fecha_programada] DATETIME2(6) NOT NULL,
    [fecha_entrega] DATETIME2(6),
    [importe_traslado] DECIMAL(18,2),
    [importe_subida] DECIMAL(18,2),
    [envio_total] DECIMAL(18,2),

    PRIMARY KEY ([id_fecha], [nro_cliente]),
    FOREIGN KEY ([id_fecha]) REFERENCES [NULLIX].[BI_Dimension_Tiempo]([id_fecha]),
    FOREIGN KEY ([nro_cliente]) REFERENCES [NULLIX].[BI_Dimension_Cliente]([nro_cliente])
);
GO