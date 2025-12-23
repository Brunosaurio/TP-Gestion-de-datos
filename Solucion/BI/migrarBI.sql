-- Dimensión Tiempo
USE [GD1C2025];
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

INSERT INTO [NULLIX].[BI_Dimension_Tiempo]
    ([id_fecha], [fecha], [dia], [mes], [cuatrimestre], [anio])
SELECT DISTINCT
    CAST(FORMAT(f.fecha, 'yyyyMMdd') AS BIGINT) AS id_fecha,
    CAST(f.fecha AS DATE) AS fecha,
    DAY(f.fecha) AS dia,
    MONTH(f.fecha) AS mes,
    CASE
        WHEN MONTH(f.fecha) BETWEEN 1 AND 4 THEN 1
        WHEN MONTH(f.fecha) BETWEEN 5 AND 8 THEN 2
        ELSE 3
    END AS cuatrimestre,
    YEAR(f.fecha) AS anio
FROM (SELECT fecha_hora_pedido AS fecha FROM [NULLIX].Pedido
      UNION
      SELECT pedido_cancelacion_fecha FROM [NULLIX].Pedido_Cancelado
      UNION
      SELECT factura_fecha FROM [NULLIX].Factura
      UNION
      SELECT fecha_compra FROM [NULLIX].Compra
      UNION
      SELECT fecha_programada FROM [NULLIX].Envio
      UNION
      SELECT fecha_entrega FROM [NULLIX].Envio
) AS f
WHERE f.fecha IS NOT NULL


-- Dimensión Cliente
INSERT INTO [NULLIX].[BI_Dimension_Cliente] (
    [nro_cliente], [dni], [nombre], [apellido], [fechaNacimiento], [mail], [direccion],
    [telefono], [rango_etario], [nom_localidad], [nom_provincia]
)
SELECT 
    c.nro_cliente,
    c.dni,
    c.nombre,
    c.apellido,
    c.fechaNacimiento,
    c.mail,
    c.direccion,
    c.telefono,
    CASE 
        WHEN DATEDIFF(YEAR, c.fechaNacimiento, GETDATE()) < 25 THEN '<25'
        WHEN DATEDIFF(YEAR, c.fechaNacimiento, GETDATE()) BETWEEN 25 AND 35 THEN '25 - 35'
        WHEN DATEDIFF(YEAR, c.fechaNacimiento, GETDATE()) BETWEEN 36 AND 50 THEN '35 - 50'
        ELSE '>50'
    END AS rango_etario,
    l.nom_localidad,
    p.nom_provincia
FROM [NULLIX].[Cliente] c
JOIN [NULLIX].[Localidad] l ON c.cod_localidad = l.cod_localidad
JOIN [NULLIX].[Provincia] p ON l.cod_prov = p.cod_prov;



-- Dimensión Sucursal
INSERT INTO [NULLIX].[BI_Dimension_Sucursal] 
    ([nro_sucursal], [direccion], [telefono], [mail], [nom_localidad], [nom_provincia])
SELECT 
    s.nro_sucursal,
    s.direccion,
    s.telefono,
    s.mail,
    l.nom_localidad,
    p.nom_provincia
FROM [NULLIX].[Sucursal] s
JOIN [NULLIX].[Localidad] l ON s.cod_localidad = l.cod_localidad
JOIN [NULLIX].[Provincia] p ON l.cod_prov = p.cod_prov;

-- Dimensión Estado
INSERT INTO [NULLIX].[BI_Dimension_Estado] (cod_estado, descripcion)
SELECT [cod_estado], [descripcion] FROM [NULLIX].[Estado];

-- Dimensión Turno
Insert Into [NULLIX].[BI_Dimension_Turno] ([franja_horaria])
Values('08:00 - 14:00'), ('14:00 - 20:00')


-- Dimensión Proveedor
INSERT INTO [NULLIX].[BI_Dimension_Proveedor] 
    ([nro_proveedor], [razon_social], [cuit], [direccion], [telefono], [mail], [nom_localidad], [nom_provincia])
SELECT
    p.nro_proveedor,
    p.razon_social,
    p.cuit,
    p.direccion,
    p.telefono,
    p.mail,
    l.nom_localidad,
    pr.nom_provincia
FROM [NULLIX].[Proveedor] p
JOIN [NULLIX].[Localidad] l ON p.cod_localidad = l.cod_localidad
JOIN [NULLIX].[Provincia] pr ON l.cod_prov = pr.cod_prov;

-- Dimensión Material
INSERT INTO [NULLIX].[BI_Dimension_Material]
    ([codigo_material], [tipo_material], [material_nombre], [material_descripcion], [precio])
SELECT m.codigo_material, m.tipo_material, m.material_nombre, m.material_descripcion, m.precio FROM [NULLIX].[Material] m

-- Dimensión Sillón
INSERT INTO [NULLIX].[BI_Dimension_Sillon] (
    [codigo_sillon], [modelo], [descripcion], [alto], [ancho], [profundidad],
    [relleno_nombre], [relleno_descripcion], [relleno_densidad], [tela_nombre],
    [tela_descripcion], [tela_color], [tela_textura], [madera_nombre],
    [madera_descripcion], [madera_color], [madera_dureza], [precioSillon]
    )
SELECT 
    s.codigo_sillon,
    ms.modelo,
    ms.descripcion,
    
    mds.alto,
    mds.ancho,
    mds.profundidad,

    -- Relleno
    m_rell.material_nombre,
    m_rell.material_descripcion,
    r.relleno_densidad,

    -- Tela
    m_tela.material_nombre,
    m_tela.material_descripcion,
    t.tela_color,
    t.tela_textura,

    -- Madera
    m_madera.material_nombre,
    m_madera.material_descripcion,
    m.madera_color,
    m.madera_dureza,

    s.precio_sillon

FROM [NULLIX].[Sillon] s
JOIN [NULLIX].[Modelo_Sillon] ms ON s.codigo_modelo_sillon = ms.codigo_modelo_sillon
JOIN [NULLIX].[Medida_Sillon] mds ON s.codigo_medida = mds.codigo_medida

-- JOIN para Relleno
LEFT JOIN [NULLIX].[Material_Por_Sillon] mps_rell ON s.codigo_sillon = mps_rell.codigo_sillon
LEFT JOIN [NULLIX].[Material] m_rell ON mps_rell.codigo_material = m_rell.codigo_material
LEFT JOIN [NULLIX].[Relleno] r ON m_rell.codigo_material = r.codigo_material

-- JOIN para Tela
LEFT JOIN [NULLIX].[Material_Por_Sillon] mps_tela ON s.codigo_sillon = mps_tela.codigo_sillon
LEFT JOIN [NULLIX].[Material] m_tela ON mps_tela.codigo_material = m_tela.codigo_material
LEFT JOIN [NULLIX].[Tela] t ON m_tela.codigo_material = t.codigo_material

-- JOIN para Madera
LEFT JOIN [NULLIX].[Material_Por_Sillon] mps_madera ON s.codigo_sillon = mps_madera.codigo_sillon
LEFT JOIN [NULLIX].[Material] m_madera ON mps_madera.codigo_material = m_madera.codigo_material
LEFT JOIN [NULLIX].[Madera] m ON m_madera.codigo_material = m.codigo_material

WHERE r.codigo_material IS NOT NULL
  AND t.codigo_material IS NOT NULL
  AND m.codigo_material IS NOT NULL;


---------Hechos-------
