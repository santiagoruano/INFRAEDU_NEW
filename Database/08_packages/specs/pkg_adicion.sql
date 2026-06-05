-- =====================================================================
-- Objeto: Package PKG_ADICION
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_ADICION" AS

    PROCEDURE CREAR(
        P_FECHA IN DATE,
        P_VALOR IN NUMBER,
        P_PLAZO IN NUMBER,
        P_CONTRATO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    );

END PKG_ADICION;
/
