-- =====================================================================
-- Objeto: Package PKG_COMPROBANTE_EGRESO
-- Fuente: SCRIPT BASE DE DATOS INFRAE.sql
-- Generado para versionamiento en repositorio.
-- =====================================================================

CREATE OR REPLACE PACKAGE "INFRAE"."PKG_COMPROBANTE_EGRESO" AS

    PROCEDURE CREAR(
        P_NUMERO   IN VARCHAR2,
        P_FECHA    IN DATE,
        P_VALOR    IN NUMBER,
        P_RP_ID    IN NUMBER,
        P_ID_OUT   OUT NUMBER
    );

    PROCEDURE ACTUALIZAR(
        P_ID_COMPROBANTE IN NUMBER,
        P_NUMERO         IN VARCHAR2,
        P_FECHA          IN DATE,
        P_VALOR          IN NUMBER,
        P_RP_ID          IN NUMBER
    );

    PROCEDURE ELIMINAR(
        P_ID_COMPROBANTE IN NUMBER
    );

    FUNCTION OBTENER(
        P_ID_COMPROBANTE IN NUMBER
    ) RETURN SYS_REFCURSOR;

    FUNCTION LISTAR RETURN SYS_REFCURSOR;

END PKG_COMPROBANTE_EGRESO;
/
