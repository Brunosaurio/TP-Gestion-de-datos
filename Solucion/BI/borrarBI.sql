-- creacion de tablas del modelo BI --
-- modelo estrella/constelacion

 -- DIMENSIONES
USE [GD1C2025];
GO

DROP TABLE NULLIX.BI_Hechos_Envios;
DROP TABLE NULLIX.BI_Hechos_Compras;
DROP TABLE NULLIX.BI_Hechos_Facturacion;
DROP TABLE NULLIX.BI_Hechos_Pedidos;
DROP TABLE NULLIX.BI_Dimension_Material;
DROP TABLE NULLIX.BI_Dimension_Proveedor;
DROP TABLE NULLIX.BI_Dimension_Cliente;
DROP TABLE NULLIX.BI_Dimension_Tiempo;
DROP TABLE NULLIX.BI_Dimension_Sillon;
DROP TABLE NULLIX.BI_Dimension_Estado;
DROP TABLE NULLIX.BI_Dimension_Turno;
DROP TABLE NULLIX.BI_Dimension_Sucursal;