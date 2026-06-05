-- =====================================================================
-- Objeto: Package PKG_CDP
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_CDP" AS

    PROCEDURE CREAR(
        P_NUMERO       IN VARCHAR2,
        P_FECHA        IN DATE,
        P_VALOR        IN NUMBER,
        P_CONTRATO_ID  IN NUMBER,
        P_ID_OUT       OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_CDP       IN NUMBER,
        P_NUMERO       IN VARCHAR2,
        P_FECHA        IN DATE,
        P_VALOR        IN NUMBER,
        P_CONTRATO_ID  IN NUMBER
    );

    PROCEDURE ELIMINAR(
        P_ID_CDP IN NUMBER
    );

    FUNCTION OBTENER(
        P_ID_CDP IN NUMBER
    ) RETURN SYS_REFCURSOR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR;

END PKG_CDP;
/
