-- =====================================================================
-- Objeto: Package PKG_BENEFICIARIO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_BENEFICIARIO" AS

    PROCEDURE CREAR(
        P_CANTIDAD IN NUMBER,
        P_ETNIA_ID IN NUMBER,
        P_PROYECTO_ID IN NUMBER,
        P_ID_OUT OUT NUMBER
    );

END PKG_BENEFICIARIO;
/
