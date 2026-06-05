-- =====================================================================
-- Objeto: Package PKG_UTIL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_UTIL" AS

    FUNCTION EXISTE_PERSONA(P_ID_PERSONA IN NUMBER) RETURN NUMBER;
    FUNCTION EXISTE_CONTRATO(P_ID_CONTRATO IN NUMBER) RETURN NUMBER;
    FUNCTION EXISTE_PROYECTO(P_ID_PROYECTO IN NUMBER) RETURN NUMBER;

END PKG_UTIL;
/
