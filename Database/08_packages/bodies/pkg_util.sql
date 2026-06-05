-- =====================================================================
-- Objeto: Package Body PKG_UTIL
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE BODY "INFRAE"."PKG_UTIL" AS

    FUNCTION EXISTE_PERSONA(P_ID_PERSONA IN NUMBER) RETURN NUMBER IS
        V_COUNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_COUNT
        FROM INFRA_PERSONA
        WHERE ID_PERSONA = P_ID_PERSONA;

        RETURN V_COUNT;
    END;

    FUNCTION EXISTE_CONTRATO(P_ID_CONTRATO IN NUMBER) RETURN NUMBER IS
        V_COUNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_COUNT
        FROM INFRA_CONTRATO
        WHERE ID_CONTRATO = P_ID_CONTRATO;

        RETURN V_COUNT;
    END;

    FUNCTION EXISTE_PROYECTO(P_ID_PROYECTO IN NUMBER) RETURN NUMBER IS
        V_COUNT NUMBER;
    BEGIN
        SELECT COUNT(*)
        INTO V_COUNT
        FROM INFRA_PROYECTO
        WHERE ID_PROYECTO = P_ID_PROYECTO;

        RETURN V_COUNT;
    END;

END PKG_UTIL;
/
