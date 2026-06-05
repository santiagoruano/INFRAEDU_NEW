-- =====================================================================
-- Objeto: Package PKG_RP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_RP" AS

    PROCEDURE CREAR(
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_CDP_ID   IN NUMBER,
        P_ID_OUT   OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_RP    IN NUMBER,
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_CDP_ID   IN NUMBER
    );

    PROCEDURE ELIMINAR(
        P_ID_RP IN NUMBER
    );

    FUNCTION OBTENER(
        P_ID_RP IN NUMBER
    ) RETURN SYS_REFCURSOR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR;

END PKG_RP;
/
